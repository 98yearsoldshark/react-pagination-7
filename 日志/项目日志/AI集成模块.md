# AI集成模块

## 功能概述

该模块实现了将AI助手功能集成到学生端应用中，主要包括以下功能：

1. 在学生端应用中添加AI对话功能，支持多种使用场景
2. 实现主程序(5173端口)和AI助手程序(5011端口)之间的数据通信
3. 将OCR识别的题目结果自动传递给AI助手程序

## 实现细节

### AI对话组件

1. 创建了可复用的AI对话组件，支持三种使用模式：
   - 嵌入式使用：悬浮在页面上，可拖拽移动的对话窗口
   - 助手式使用：在页面右侧显示对话窗口，适合边看文章边对话
   - 正常式使用：全屏显示AI对话页面，使用全部功能

2. 组件结构：
   - `AiDialog.tsx`：实现不同模式的对话窗口渲染
   - `AiButton.tsx`：提供AI对话入口按钮，支持下拉菜单选择模式
   - `index.ts`：导出组件，方便在其他模块中引用

### 程序间通信功能

1. 主程序与AI助手程序通信机制：
   - 主要通信方式：使用iframe + postMessage API实现跨端口通信
   - 备选通信方式：使用localStorage作为备选通信媒介
   - 主程序查找含有5011端口的iframe并直接发送消息
   - AI助手程序通过监听message事件接收数据

2. 副程序postMessage接收实现：
   - 在chat.tsx中添加message事件监听器
   - 验证消息来源，只接收来自合法源的消息（http://localhost:5173）
   - 将接收到的数据保存到localStorage实现数据持久化
   - 直接调用SearchService.updateOCRPrompt方法处理OCR识别结果
   - 添加详细日志记录，区分postMessage和localStorage两种接收方式

3. OCR识别结果传递流程：
   - 在OCR识别页面添加"传递给AI助手"按钮
   - 点击按钮后，系统先尝试查找AI助手iframe并使用postMessage发送数据
   - 如果找不到iframe或发送失败，则回退到localStorage方法
   - AI助手程序检测到消息或数据变化后，将结果添加到提示词列表中
   - 当OCR页面关闭或切换时，自动清除共享数据

4. 数据格式：
   ```javascript
   {
     type: 'OCR_QUESTION_RESULT',
     content: '识别题目结果：[题目内容]',
     timestamp: [时间戳]
   }
   ```

5. 数据传递验证与确认：
   - 主程序端保存数据后进行验证，确保数据成功存入localStorage
   - 副程序端添加了验证机制，确认提示词成功添加到搜索列表
   - 在控制台以高亮方式打印添加的提示词前20字符，方便开发人员确认
   - 添加事件监听器实时响应变化，确保数据传递的可靠性

## 使用方法

1. 在任意页面添加AI对话功能：
   ```jsx
   import { AiButton, AiDialog } from './components/ai';
   
   function YourComponent() {
     const [aiMode, setAiMode] = useState(null);
     
     const handleAiMode = (mode) => {
       setAiMode(mode);
     };
     
     const closeAiDialog = () => {
       setAiMode(null);
     };
     
     return (
       <div>
         {/* 添加AI按钮 */}
         <AiButton onSelectMode={handleAiMode} buttonText="AI助手" showDropdown={true} />
         
         {/* 添加AI对话组件 */}
         <AiDialog mode={aiMode} onClose={closeAiDialog} />
       </div>
     );
   }
   ```

2. OCR识别结果传递：
   在OCR识别页面，点击"传递给AI助手"按钮将识别结果发送给AI助手程序。
   - 传递成功后会在控制台显示确认信息和内容预览
   - 副程序收到数据后会显示绿色高亮的确认信息
   - 用户可通过输入"/"后查看已添加的识别结果提示词

## 注意事项

1. 主程序使用5173端口，AI助手程序使用5011端口
2. 两个程序需要在同一浏览器中运行，才能通过localStorage共享数据
3. 页面关闭时会自动清除共享数据，避免数据残留
4. 浏览器控制台可以用于验证数据传递是否成功 