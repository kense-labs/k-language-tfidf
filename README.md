# k-language-tfidf

K1754 · 词频向量 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

平滑 TF-IDF 词频-逆文档频率权重计算器，校验文档总数与词项文档频次范围 1 <= df <= total_docs。

## 架构与安装

根门面 [`language_tfidf.k`](language_tfidf.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import language_tfidf;`：

```sh
k add kense-labs/k-language-tfidf --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](language_tfidf.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：词频 tf、文档频次 df 与总文档数 N 组合共 24 组状态，保证 TF-IDF 非负且稀有词权重更高。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
