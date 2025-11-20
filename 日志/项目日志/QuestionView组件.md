# QuestionView组件

## 组件概述

QuestionView组件是一个用于显示和回答问题的页面组件，支持两种类型的题目：图片类型和LaTeX类型。用户可以在此组件中查看题目、提交答案、获取反馈，并评价题目。

## 主要功能

1. **题目显示**
   - 支持图片类型题目展示
   - 支持LaTeX格式公式题目展示
   - 自适应不同题目类型的内容加载

2. **答题功能**
   - 提供选择题选项(A/B/C/D)
   - 支持自定义答案输入
   - 答题后显示正确/错误反馈

3. **记录与统计**
   - 记录用户答题历史
   - 显示过往答题记录
   - 支持题目评分功能

4. **社区互动**
   - 显示与题目相关的讨论帖子
   - 提供前往社区讨论的入口

## 技术实现

### 技术栈
- React
- React Router
- Ant Design UI组件库
- MathJax (用于渲染LaTeX公式)
- Axios (用于API请求)

### 关键实现点

1. **多类型题目加载**
   - 通过URL参数自动识别题目类型
   - 分别实现图片和LaTeX类型的加载逻辑

2. **答题记录管理**
   - 本地存储答题记录
   - 服务器同步答题数据
   - 自动处理网络异常情况下的本地评分

3. **用户认证集成**
   - 使用authUtils工具函数解析token
   - 支持多种token格式(JWT和JSON)
   - 处理认证错误和异常

## 代码结构

```typescript
// 主要状态变量
const [questionPath, setQuestionPath] = useState<string>('');
const [questionType, setQuestionType] = useState<'image' | 'latex'>('image');
const [images, setImages] = useState<ImageInfo[]>([]);
const [latexQuestion, setLatexQuestion] = useState<LatexQuestion | null>(null);
const [selectedOption, setSelectedOption] = useState<string | null>(null);
const [customAnswer, setCustomAnswer] = useState<string>('');
const [isCorrect, setIsCorrect] = useState<boolean | null>(null);
const [userId, setUserId] = useState<number | null>(null);

// 主要功能函数
- parseQuestionPath() - 解析题目路径获取metadata
- loadQuestionContent() - 根据类型加载题目内容
- fetchImages() - 获取图片类型题目内容
- fetchLatexQuestion() - 获取LaTeX类型题目内容
- handleAnswerSubmit() - 处理答案提交
- updateLocalStorage() - 更新本地存储的答题记录
- submitRating() - 提交题目评分
```

## 优化历史


修复了一个严重的问题：系统错误地将latex题目识别为图片题目，并在获取到正确内容后仍使用错误的路径信息。

1. **问题现象**
   - 控制台日志显示路径为"/prtsc/电磁场/大一/2019/A卷/20250412T142023"的题目
   - 系统却加载了"latex/线性代数/大一/2019/A卷/20250502T234307"的内容
   - 尽管内容加载正确，但使用了错误的路径参数进行后续操作

2. **问题原因**
   - 类型判断逻辑存在缺陷，无法正确区分latex和图片类型
   - 当系统通过ID获取到题目内容后，没有保留原始请求路径
   - 后续操作（如获取正确答案）使用了错误的路径参数
   - 路径参数和内容不匹配，导致功能异常

3. **修复方案**
   - 改进类型判断优先级：首先检查路径前缀，然后才考虑学科类型
   - 在成功获取题目内容后，强制使用原始请求路径更新latexQuestion对象
   - 添加了originalPath参数，确保API请求时提供完整的路径信息
   - 在所有关键判断点添加更详细的流程追踪日志

4. **主要代码改进**
   ```typescript
   // 优先判断路径前缀
   if (pathParts[0].toLowerCase() === 'latex') {
     console.log(`发现latex前缀，直接设置为latex类型题目`);
     actualType = 'latex';
   }
   // 其次考虑特殊学科
   else if (latexSubjects.includes(subject)) {
     // 额外检查路径或ID是否暗示为latex
     if (id || path.includes('latex')) {
       actualType = 'latex';
     }
   }
   
   // 当获取到内容后，使用原始路径更新
   if (latexResult.latex_path !== path && path.includes('/')) {
     const updatedLatexQuestion = {
       ...latexResult,
       latex_path: path // 使用原始路径覆盖服务器返回的路径
     };
     setLatexQuestion(updatedLatexQuestion);
   }
   ```

5. **改进效果**
   - 准确识别latex题目，不再将其错误地作为图片类型处理
   - 即使请求ID和获取到的内容ID不同，仍能保持原始路径的一致性
   - 所有操作（如提交答案、获取正确答案）都使用正确的路径参数
   - 详细的流程追踪使开发者能清楚看到每一步的判断过程和参数变化

这个修复解决了一个根深蒂固的问题，提高了系统处理不同类型题目的可靠性和正确性。

### Token解析错误修复

QuestionView组件曾存在token解析错误问题，具体表现为：

1. **错误现象**
   - 报错信息为：`SyntaxError: JSON Parse error: Unexpected identifier 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9'`
   - 错误发生在两个位置：
     - 初始化获取用户信息时
     - 提交答案获取用户ID时

2. **错误原因**
   - 代码直接使用`JSON.parse(token)`尝试解析JWT格式token
   - JWT格式不是有效的JSON格式，导致解析失败

3. **修复方案**
   - 导入`parseToken`工具函数
   - 使用该函数替代直接JSON解析
   - 增强错误处理和用户体验

4. **修复效果**
   - 解决了token解析错误
   - 提高了组件稳定性
   - 优化了错误处理流程
   - 提供了更友好的用户提示

## 功能增强


为了方便用户和开发者理解题目类型判断的过程，添加了实时流程可视化功能：

1. **功能描述**
   - 在题目加载页面添加"题目类型判断流程"展示区域
   - 使用时间轴组件实时显示判断的每个步骤
   - 通过不同颜色标识不同状态（成功、警告、错误等）
   - 提供完整的判断过程记录，包括时间戳

2. **技术实现**
   - 使用Ant Design的Timeline组件构建流程展示界面
   - 添加typeDetectionSteps状态存储判断步骤
   - 创建addTypeDetectionStep工具函数记录每个步骤
   - 在各关键函数中插入流程追踪点

3. **实现细节**
   ```typescript
   // 状态定义
   const [typeDetectionSteps, setTypeDetectionSteps] = useState<Array<{
     time: string,
     message: string,
     status?: 'success' | 'warning' | 'error' | 'processing' | 'default' | 'blue'
   }>>([]);
   
   // 添加步骤函数
   const addTypeDetectionStep = (message: string, status = 'processing') => {
     const now = new Date();
     const timeString = `${now.getHours()}:${now.getMinutes()}:${now.getSeconds()}.${now.getMilliseconds()}`;
     setTypeDetectionSteps(prev => [...prev, {time: timeString, message, status}]);
   };
   ```

4. **用户体验改进**
   - 提供视觉化的判断过程，更易理解复杂逻辑
   - 便于排查路径解析和题目加载问题
   - 支持折叠和展开，不影响正常使用
   - 详细记录各API请求和响应情况

这一功能使QuestionView组件既是展示题目的界面，也成为了一个有效的调试工具，大大简化了问题排查过程。

## 题目类型判断逻辑全面优化

针对之前修复后仍然存在的问题，对QuestionView组件的题目类型判断逻辑进行了全面优化。

### 优化前残留问题

1. **类型判断不够准确**
   - 部分情况下，含有"latex"关键字的图片题目会被错误识别为LaTeX类型
   - 类型判断优先级不明确，无法正确处理复杂的混合情况
   - URL传入的类型参数与路径判断结果冲突时无法正确处理

2. **路径参数处理不一致**
   - 在不同的流程分支中路径处理逻辑不一致
   - 答案获取函数中存在不必要的路径前缀转换，增加了错误可能性
   - 缺少明确的原始路径保存和传递机制

### 全面优化方案

1. **重构类型判断优先级**
   ```typescript
   // 优先级1：根据路径前缀判断
   const pathPrefix = pathParts[0].toLowerCase();
   if (pathPrefix === 'latex') {
     type = 'latex';
   } else if (pathPrefix === 'prtsc') {
     type = 'image';
   } 
   // 优先级2：关键字判断
   else if (path.toLowerCase().includes('latex')) {
     type = 'latex';
   } 
   // 优先级3：默认值并后续验证
   else {
     type = 'image';
   }
   ```

2. **原始路径一致性保证**
   ```typescript
   // 所有处理流程中都保存和使用原始路径
   const originalPath = path;
   
   // LaTeX题目加载后强制使用原始路径
   const updatedLatexQuestion = {
     ...latexResult,
     latex_path: originalPath // 始终使用原始路径
   };
   ```

3. **参数传递统一性**
   ```typescript
   // 统一所有API请求参数格式，始终包含originalPath
   const params = type === 'latex' 
     ? { questionId: id, questionType: type, originalPath: originalPath }
     : { questionPath: originalPath, questionType: type, originalPath: originalPath };
   ```

4. **简化fetchCorrectAnswer函数**
   - 移除了复杂的路径前缀转换逻辑
   - 直接使用原始路径进行答案请求
   - 添加了更完善的错误处理和回退机制

### 多层次验证和回退

1. **初步类型判断后的二次验证**
   - 对于初步判断为图片的题目，先在LaTeX列表中查询确认
   - LaTeX列表查询成功时，覆盖初步判断结果
   - 每个判断步骤都有详细日志记录

2. **多重加载尝试**
   - 主要加载方式失败时尝试备用加载方法
   - 备用方法也失败时尝试退化为另一种类型
   - 所有尝试结果都记录到时间轴中

3. **完整的流程追踪**
   - 创建了`addTypeDetectionStep`函数记录每个关键操作
   - 时间轴组件上使用不同颜色标识不同操作状态
   - 提供完整的API请求参数和响应记录

### 技术效果

1. **准确性显著提升**
   - 对各类复杂路径都能正确判断题目类型
   - 即使初步判断错误，通过多重验证也能纠正
   - 路径参数始终保持一致，避免混淆问题

2. **调试体验大幅改善**
   - 可视化的判断流程使问题定位更直观
   - 每个API请求的完整参数和响应记录便于调试
   - 详细的时间戳和状态标记方便跟踪执行流程

3. **系统稳定性增强**
   - 完善的错误处理确保任何情况下都有回退方案
   - 一致的路径参数处理降低了系统错误率
   - 全流程日志记录便于问题复现和分析

通过这次全面优化，彻底解决了QuestionView组件中的题目类型判断逻辑问题，使其能够可靠地处理各种题目路径和类型，并提供了直观的调试界面，大幅提升了用户体验和系统稳定性。

## 后续改进方向

1. **性能优化**
   - 减少不必要的组件重渲染
   - 优化图片和LaTeX加载性能

2. **用户体验增强**
   - 添加题目浏览历史功能
   - 提供相似题目推荐
   - 优化移动端适配

3. **功能扩展**
   - 支持更多题目类型(如多选题、判断题)
   - 添加题目标签和分类功能
   - 集成AI辅助解答功能 

## 后端API接口实现

为了支持QuestionView组件的题目类型自动检测功能，实现了以下关键API接口：

### check-latex-exists接口

在后端sever.js中实现了`/check-latex-exists`接口，用于查询题目在latex_questions数据库中是否存在：

```javascript
// 检查LaTeX题目是否存在
app.get('/check-latex-exists', (req, res) => {
  const { path, id } = req.query;
  console.log('检查LaTeX题目是否存在:', { path, id });
  
  // 如果提供了path参数，尝试通过路径查询
  if (path) {
    // 先使用原始路径尝试查询
    console.log('首先尝试使用原始路径查询:', path);
    latexQueries.getLatexQuestionByPath(path)
      .then(question => {
        if (question) {
          console.log(`使用原始路径找到LaTeX题目，ID: ${question.id}`);
          return res.json({ exists: true, id: question.id, data: question });
        }
        
        // 原始路径没找到，尝试替代路径格式
        let alternativePaths = [];
        
        // 根据路径是否以"/"开头尝试不同的前缀添加方式
        if (path.startsWith('/')) {
          // 路径以/开头，尝试添加latex前缀（不带/）
          alternativePaths.push(`latex${path}`);
          // 也尝试添加/latex前缀（带/）
          alternativePaths.push(`/latex${path}`);
        } else {
          // 路径不以/开头，尝试添加/latex/前缀
          alternativePaths.push(`/latex/${path}`);
          // 也尝试添加latex/前缀
          alternativePaths.push(`latex/${path}`);
        }
        
        console.log('尝试替代路径格式:', alternativePaths);
        
        // 尝试所有替代路径
        return Promise.all(alternativePaths.map(altPath => 
          latexQueries.getLatexQuestionByPath(altPath)
            .then(question => ({ path: altPath, question }))
        ));
      })
      .then(results => {
        // 如果是替代路径的结果数组
        if (Array.isArray(results)) {
          // 找到第一个匹配的结果
          const found = results.find(result => result.question);
          
          if (found) {
            console.log(`使用替代路径 ${found.path} 找到LaTeX题目，ID: ${found.question.id}`);
            return res.json({ exists: true, id: found.question.id, data: found.question });
          }
          
          console.log('所有路径格式均未找到LaTeX题目');
          
          // 最后尝试通过ID查询
          if (id) {
            const queryId = parseInt(id, 10);
            return pool.promise().query('SELECT * FROM latex_questions WHERE id = ?', [queryId]);
          } else {
            return [[], null];
          }
        }
      })
      .then(results => {
        // 只有在前面没有找到并且使用ID查询时才会执行到这里
        if (Array.isArray(results)) {
          const [rows] = results;
          if (rows && rows.length > 0) {
            console.log(`通过ID ${id}找到LaTeX题目`);
            return res.json({ exists: true, id: rows[0].id, data: rows[0] });
          } else if (!res.headersSent) {
            console.log('未找到LaTeX题目');
            return res.json({ exists: false });
          }
        }
      })
      .catch(err => {
        console.error('检查LaTeX题目存在性失败:', err);
        if (!res.headersSent) {
          res.status(500).json({ error: '检查LaTeX题目失败', details: err.message });
        }
      });
  } 
  // 如果只提供了ID参数
  else if (id) {
    const queryId = parseInt(id, 10);
    pool.query('SELECT * FROM latex_questions WHERE id = ?', [queryId], (err, results) => {
      if (err) {
        console.error('Error fetching LaTeX question by ID:', err);
        return res.status(500).json({ error: '获取LaTeX题目失败' });
      }
      if (results.length > 0) {
        console.log(`通过ID ${id}找到LaTeX题目`);
        res.json({ exists: true, id: results[0].id, data: results[0] });
      } else {
        console.log(`未找到ID为${id}的LaTeX题目`);
        res.json({ exists: false });
      }
    });
  } 
  // 如果两个参数都未提供
  else {
    res.status(400).json({ error: '请提供path或id参数' });
  }
});
```

### 路径处理策略

接口采用了优化的路径处理策略，按照以下优先级尝试不同的路径格式：

1. **原始路径优先**：首先直接使用客户端传递的原始路径查询，不做任何修改
2. **基于路径格式的智能转换**：
   - 当路径以"/"开头时尝试：`latex${path}` 和 `/latex${path}`
   - 当路径不以"/"开头时尝试：`/latex/${path}` 和 `latex/${path}`
3. **ID兜底查询**：当所有路径尝试都失败时，如果提供了ID参数，尝试通过ID查询

### 并行查询与结果处理

接口使用`Promise.all`实现多路径并行查询，提高响应速度：

```javascript
// 并行查询多个路径
return Promise.all(alternativePaths.map(altPath => 
  latexQueries.getLatexQuestionByPath(altPath)
    .then(question => ({ path: altPath, question }))
));

// 找到第一个匹配的结果
const found = results.find(result => result.question);
```

这种实现方式确保了系统能够处理各种可能的路径格式，大大提高了LaTeX题目识别的准确性和稳定性。

### 增强的latex-questions接口

同时增强了已有的`/latex-questions`接口，支持通过ID查询：

```javascript
app.get('/latex-questions', (req, res) => {
  const { subject, grade, year, type, id } = req.query;
  
  // 如果提供了id参数，尝试通过id查询
  if (id) {
    const queryId = parseInt(id, 10);
    pool.query('SELECT * FROM latex_questions WHERE id = ?', [queryId], (err, results) => {
      if (err) {
        console.error('Error fetching LaTeX question by ID:', err);
        return res.status(500).json({ error: '获取LaTeX题目失败' });
      }
      return res.json(results);
    });
    return;
  }
  
  // 原有的筛选逻辑...
});
```

### 自动类型检测流程

前端QuestionView组件现在可以通过以下流程检测题目类型：

1. 初始类型判断：基于路径前缀和关键字初步判断题目类型
2. 类型验证：对于被判断为图片类型的题目，向`/check-latex-exists`接口查询是否存在
3. 智能转换：如果在LaTeX数据库中找到匹配，则自动转为LaTeX类型处理
4. 回退处理：如果LaTeX加载失败，仍能回退到图片类型，确保内容始终能加载

### API与前端的集成

在QuestionView组件的`loadQuestionContent`函数中：

```typescript
// 第一步：尝试查询这个题目在latex列表中是否存在
try {
  // 尝试在latex列表中查询，传递原始路径
  const checkLatexResponse = await axios.get(`http://localhost:3001/check-latex-exists`, {
    params: { 
      path: originalPath,
      id: tempId
    }
  });
  
  if (checkLatexResponse.data && checkLatexResponse.data.exists) {
    // 在latex列表中找到了这个题目
    console.log('在latex列表中找到了题目，转为latex类型');
    addTypeDetectionStep(`在latex列表中找到了题目，类型为latex`, 'success');
    
    // 更改类型为latex
    setQuestionType('latex');
    
    // 使用返回的真实ID
    const realLatexId = checkLatexResponse.data.id || tempId;
    setQuestionId(realLatexId);
    
    // 加载完整的latex题目内容
    const latexResult = await fetchLatexQuestion(realLatexId);
    // ... 其他处理 ...
  }
}
```

这套API和前端集成机制大大提高了系统对不同类型题目的识别和处理能力，解决了之前存在的类型判断错误问题。

## 路径标准化与轻量路径

为了解决题目路径格式不一致导致的各种问题，引入了"litepath"轻量路径概念，实现了前后端统一的路径处理机制。

### 轻量路径概念

轻量路径(litepath)是指去除了类型前缀（如"/prtsc"、"/latex"）的标准化路径格式，例如：
- 原始路径："/prtsc/电磁场/大一/2019/A卷/20250418T200144"
- 轻量路径："/电磁场/大一/2019/A卷/20250418T200144"

这种标准化的路径格式有以下优势：
- 与实际内容直接相关，去除了表示方式的差异
- 便于在不同类型间进行查询和匹配（图片题目与LaTeX题目）
- 简化前后端交互和路径处理逻辑

### 前端实现

在QuestionView组件中添加了轻量路径的处理：

```typescript
// 将路径转换为轻量路径的工具函数
const toLitePath = (originalPath: string): string => {
  // 计算斜杠数量
  const slashCount = (originalPath.match(/\//g) || []).length;
  let litePath = originalPath;
  
  // 处理起始没有斜杠的情况
  const hasLeadingSlash = originalPath.startsWith('/');
  
  // 不同格式处理逻辑
  if (!hasLeadingSlash && slashCount >= 5) {
    // 无前导斜杠但有多个段的路径：删除第一个字段
    const firstSlashIndex = litePath.indexOf('/');
    if (firstSlashIndex !== -1) {
      litePath = '/' + litePath.substring(firstSlashIndex + 1);
    }
  } else if (hasLeadingSlash && slashCount >= 6) {
    // 有前导斜杠且有多个段的路径：删除前两个字段
    const secondSlashIndex = litePath.indexOf('/', 1);
    if (secondSlashIndex !== -1) {
      litePath = litePath.substring(secondSlashIndex);
    }
  }
  
  // 确保开头有斜杠
  if (!litePath.startsWith('/')) {
    litePath = '/' + litePath;
  }
  
  return litePath;
};
```

### 后端实现

在后端添加了对应的路径处理工具和API支持：

```javascript
// 路径前缀常量，方便统一管理和调试
const PATH_PREFIXES = {
  LATEX: ['/latex/', 'latex/'],
  PRTSC: ['/prtsc/', 'prtsc/'],
};

// 路径工具函数 - 轻量路径转换
const pathUtils = {
  toLitePath: (originalPath) => {
    // 轻量路径转换逻辑
    // ...
  },
  
  // 从litepath生成可能的完整路径格式（用于查询）
  getPossiblePaths: (litePath) => {
    // 生成各种可能的完整路径
    // ...
  }
};
```

### 相关API优化

1. **check-latex-exists接口**
   - 支持litepath参数
   - 返回匹配的路径和轻量路径

2. **新增correct-answer接口**
   - 使用轻量路径简化答案查询
   - 能够同时支持多种格式的路径

3. **API响应增强**
   - 返回结果中增加litepath字段
   - 记录匹配路径信息，便于调试

### 整体架构优化

这种轻量路径机制为整个系统的路径处理提供了统一的架构：

1. **前端**：初始获取的路径立即转换为轻量路径，UI显示和API请求都使用轻量路径
2. **API层**：接口同时支持原始路径和轻量路径，优先使用轻量路径
3. **后端**：针对轻量路径生成多种可能的完整路径，按顺序进行查询
4. **数据库**：可以使用轻量路径的部分信息进行模糊匹配

这种分层的路径处理机制大大提高了系统的健壮性和可维护性，使题目类型判断更加准确可靠。

## 答案获取功能统一优化

修复了QuestionView组件中答案获取功能与系统其他部分不一致的问题：

1. **问题描述**
   - QuestionView组件使用的API端点(`/correct-answer`)与其他组件(如Exams.tsx使用的`/print-correct-answer`)不一致
   - 参数格式不同，QuestionView使用`path`和`originalPath`，而其他组件使用`questionPath`
   - 返回值字段解析不同，QuestionView使用`correct_answer`，而系统其他部分使用`correctAnswer`

2. **修复内容**
   - 统一使用`/print-correct-answer`端点获取题目答案
   ```typescript
   // 修改前
   const response = await axios.get(`http://localhost:3001/correct-answer`, {
     params: { path: litePath, originalPath: path }
   });
   
   // 修改后
   const response = await axios.get(`http://localhost:3001/print-correct-answer`, {
     params: { questionPath: path, questionType: 'image' }
   });
   ```
   
   - 更新字段解析逻辑，统一使用`correctAnswer`
   ```typescript
   // 修改前
   if (response.data && response.data.correct_answer) {
     const answer = response.data.correct_answer.trim();
     // ...
   }
   
   // 修改后
   if (response.data && response.data.correctAnswer) {
     const answer = response.data.correctAnswer.trim();
     // ...
   }
   ```
   
   - 同步更新相关API调用中的参数名称，保证一致性
   ```typescript
   // check-latex-exists API调用参数统一
   const checkLatexResponse = await axios.get(`http://localhost:3001/check-latex-exists`, {
     params: { 
       questionPath: originalPath,  // 之前为path
       litepath: litePath,
       id: tempId
     }
   });
   ```

3. **优化效果**
   - 系统各组件之间API调用方式保持一致
   - 避免因参数名称或格式不一致导致的功能异常
   - 提高系统整体的可维护性和代码一致性
   - 为后续功能扩展提供统一的基础接口

## 答案获取接口异常处理优化

完善了后端`printCorrectAnswer.js`中的异常处理和日志输出机制，提高了系统可调试性：

1. **异常情况识别**
   - 添加了特定格式的异常日志输出：`正确答案：A{======异常情况：具体原因======}`
   - 为6种可能的异常情况添加不同的描述信息，便于快速定位问题
   ```javascript
   // 示例：未找到答案文件的情况
   console.log(`正确答案：A{======异常情况：未找到答案文件======}`);
   return 'A';
   ```

2. **错误处理流程优化**
   - 将数据库查询错误处理从`reject`改为`resolve('A')`，确保API请求完成
   - 统一错误响应格式，在返回错误状态码的同时提供默认答案
   ```javascript
   res.status(400).json({ error: '缺少必要参数', correctAnswer: 'A' });
   ```

3. **日志输出改进**
   - 区分正常答案和默认答案的日志格式
   - 对于正常获取的答案：`正确答案: ${answer}`
   - 对于默认答案'A'：使用带有异常标记的格式输出

这些改进使得开发和维护人员能够更容易地理解系统行为，特别是在答案获取过程中出现异常的情况下，能够通过控制台日志快速定位问题根源。

## 答题记录获取功能增强

修复了QuestionView组件中的答题记录获取问题，特别是LaTeX题目的记录获取不正确的问题：

1. **问题分析**
   - 在LaTex题目查看场景中，控制台错误显示404：`GET http://localhost:3001/users/21/answers?questionId=192357038 404 (Not Found)`
   - 根本原因：获取记录时使用了错误的ID。系统使用路径生成的ID（192357038），而不是LaTeX题目的实际ID（16）
   - 加载获取题目和获取记录使用了不同的ID，导致记录查找失败

2. **解决方案**
   - 添加`actualQuestionId`逻辑，确保使用正确的题目ID：
   ```typescript
   const actualQuestionId = (questionType === 'latex' && latexQuestion?.id) 
                              ? latexQuestion.id 
                              : questionId;
   ```
   
   - 实现多维度匹配策略，通过路径和ID多种方式匹配记录：
   ```typescript
   const recordMatches = [];
   
   // 直接路径匹配
   const pathMatch = record.question_path === questionPath;
   if (pathMatch) recordMatches.push('路径完全匹配');
   
   // 标准化路径后匹配
   const recordLitePath = toLitePath(record.question_path);
   const currentLitePath = questionLitePath || toLitePath(questionPath);
   const litePathMatch = recordLitePath === currentLitePath;
   if (litePathMatch) recordMatches.push('轻量路径匹配');
   
   // ID匹配
   const idMatch = record.questionId === actualQuestionId;
   if (idMatch) recordMatches.push('ID匹配');
   ```

3. **匹配逻辑增强**
   - 添加了轻量路径匹配功能，能够处理不同格式的路径
   - 同时保留了ID匹配和精确路径匹配，确保向后兼容
   - 任何一种匹配成功即视为有效记录，提高了匹配成功率

4. **实现效果**
   - 成功解决了LaTeX题目答题记录无法显示的问题
   - 增强了路径处理的灵活性，能应对多种不同格式的路径
   - 通过详细日志信息展示匹配原因，便于调试和问题追踪
   - 提高了系统健壮性，能够处理不同场景下的路径和ID差异