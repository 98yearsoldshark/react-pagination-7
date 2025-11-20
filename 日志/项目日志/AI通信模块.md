# AI通信模块

**更新时间**: 2025-05-03

## 模块概述

AI通信模块实现了主程序(5173端口)与AI助手程序(5011端口)之间的数据交互功能，解决了不同源应用程序之间的通信问题。该模块采用企业级架构，支持多种通信方式和数据类型，具有高可扩展性和可靠性。

## 核心功能

1. **双向通信**: 支持主程序向AI助手发送数据，以及AI助手响应主程序
2. **多种通信方式**: 实现了基于postMessage和localStorage的混合通信机制
3. **多种数据类型**: 支持文本、LaTeX、图片和OCR结果等多种数据类型
4. **可靠性设计**: 内置错误处理和备选通信机制，确保通信稳定性
5. **安全性考虑**: 包含来源验证和数据验证，防止恶意消息

## 技术架构

模块采用分层架构设计，包含以下核心组件：

### 1. 核心通信层 (CommunicationService.ts)

- 实现单例通信服务
- 管理消息发送与接收
- 提供事件监听机制
- 处理错误和异常情况

```typescript
class CommunicationService {
  private static instance: CommunicationService;
  
  public static getInstance(): CommunicationService {
    if (!CommunicationService.instance) {
      CommunicationService.instance = new CommunicationService();
    }
    return CommunicationService.instance;
  }
  
  // 通过iframe发送消息
  private sendViaIframe(message: CommunicationMessage): CommunicationResult { ... }
  
  // 通过localStorage发送消息
  private sendViaLocalStorage(message: CommunicationMessage): CommunicationResult { ... }
  
  // 主要方法：发送消息到AI助手
  public sendMessageToAI(message: CommunicationMessage): CommunicationResult { ... }
}
```

### 2. 类型定义层 (types.ts)

- 定义消息类型枚举
- 规范消息接口
- 确保类型安全

```typescript
// 通信数据类型枚举
export enum MessageType {
  OCR_QUESTION_RESULT = 'OCR_QUESTION_RESULT',      // OCR识别结果
  EXAM_QUESTION_TEXT = 'EXAM_QUESTION_TEXT',        // 文本题目
  EXAM_QUESTION_LATEX = 'EXAM_QUESTION_LATEX',      // LaTeX题目
  EXAM_QUESTION_IMAGE = 'EXAM_QUESTION_IMAGE',      // 图片题目
  GENERAL_MESSAGE = 'GENERAL_MESSAGE'               // 通用消息
}

// 基础消息接口
export interface BaseMessage {
  type: MessageType | string;
  content: string;
  timestamp: number;
}

// 图片消息接口
export interface ImageMessage extends BaseMessage {
  imageUrl: string;
  imageType?: string;
  imageSize?: number;
}
```

### 3. 适配器层 (adapters.ts)

- 为不同数据类型提供专用适配器
- 简化API调用
- 隐藏底层实现细节

```typescript
export const ImageAdapter = {
  sendImage(imageUrl: string, description: string, imageType?: string): CommunicationResult {
    const message: ImageMessage = {
      type: MessageType.EXAM_QUESTION_IMAGE,
      content: description,
      timestamp: Date.now(),
      imageUrl,
      ...(imageType && { imageType })
    };

    return getCommunicationService().sendMessageToAI(message);
  }
};
```

### 4. 接收器组件 (receiver-example.ts)

- 演示AI助手端接收消息方法
- 处理各类型消息的示例代码
- 提供事件处理机制

## 使用场景

### 1. 发送题目到AI助手

用于学生查看真题时，将题目内容快速发送到AI助手进行解答：

```typescript
// 在Exams.tsx中实现的题目发送功能
const shareTitleWithAI = () => {
  if (selectedLatexQuestion) {
    // 发送LaTeX题目
    TextAdapter.sendLatexText(selectedLatexQuestion.latex_code);
  } else if (selectedFolder && images.length > 0) {
    // 发送图片题目
    ImageAdapter.sendImage(
      `http://localhost:3001${images[0].url}`, 
      `题目文件夹: ${selectedFolder}`
    );
  }
};
```

### 2. 发送OCR识别结果

通过OCR组件识别题目后，将结果发送到AI助手：

```typescript
// OCR识别后发送结果
OcrAdapter.sendOcrResult(recognizedText);
```

## AI对话组件

模块通过`AiDialog.tsx`组件提供了三种AI对话模式：

1. **嵌入式模式**: 可拖拽、可调整大小的悬浮窗口
2. **助手式模式**: 固定在页面右侧的侧边栏
3. **正常式模式**: 全屏显示的对话页面

```typescript
// 嵌入式模式示例
<div 
  ref={dialogRef}
  className="ai-dialog ai-dialog-embedded"
  style={{
    left: `${dialogPosition.x}px`,
    top: `${dialogPosition.y}px`,
    width: `${dialogSize.width}px`,
    height: `${dialogSize.height}px`,
    zIndex: zIndex
  }}
  onClick={bringToFront}
>
  {/* 对话框内容 */}
  <div className="ai-dialog-header">...</div>
  <iframe src="http://localhost:5011" className="ai-dialog-content" />
  {/* 调整大小的句柄 */}
  <div className="ai-dialog-resize-handle ai-dialog-resize-handle-right" />
</div>
```

## 交互功能

1. **窗口拖拽**: 允许用户拖动嵌入式对话框
2. **大小调整**: 可通过拖动调整窗口大小
3. **最小化/最大化**: 支持窗口的最小化和最大化操作
4. **模式切换**: 在三种对话模式之间自由切换

## 安全性设计

1. **域名白名单**: 只接受来自指定域名的消息
   ```typescript
   const ALLOWED_DOMAINS = ['http://localhost:5011'];
   ```

2. **消息验证**: 验证消息格式和内容有效性
   ```typescript
   if (!message || !message.type) {
     console.warn('接收到无效消息格式');
     return;
   }
   ```

3. **错误处理**: 捕获并记录异常，确保通信错误不影响主程序
   ```typescript
   try {
     // 通信代码
   } catch (error) {
     console.error('通信失败:', error);
     return { success: false, error: error.message };
   }
   ```

## 后续优化方向

1. **消息压缩**: 对大型消息内容进行压缩，减少传输数据量
2. **消息队列**: 实现消息队列机制，处理连续发送的消息
3. **重连机制**: 添加通信断开后的重连逻辑
4. **加密通信**: 对敏感数据实施加密保护
5. **双向认证**: 实现主程序与AI助手之间的双向认证 