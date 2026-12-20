# k-search-suggest

K0714 · 搜索建议 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

搜索建议权重排序器，筛选大于等于最低权重的候选词项，按权重降序(同权按词项号升序)返回首选建议。

## 架构与安装

根门面 [`search_suggest.k`](search_suggest.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import search_suggest;`：

```sh
k add kense-labs/k-search-suggest --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](search_suggest.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：最低权重阈值 0..4、候选数 0..3 与同分/异分权重组合共 36 组建议排序。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
