# shogicheck-engine

WebWorkerを介してUSIプロトコルで通信する将棋エンジンです。

探索部は「やねうら王 WebAssembly版」、評価関数は「つようら王11micro」、定跡は「やねうら王 標準定跡」を使っています。

## Dockerイメージのビルド

```
docker build -t yaneuraou:10.00beta --build-arg YANEURAOU_REV=7db73805414fa3878da948d25e063c60781a3a42 --no-cache .
```

## 将棋エンジンのビルド

```
docker run --rm \
  -e HOST_UID=$(id -u) \
  -e HOST_GID=$(id -g) \
  -v "$(pwd)/dist:/dist" \
  -v "$(pwd)/work:/work" \
  yaneuraou:10.00beta bash /work/build.sh
```

## デプロイ

ビルド成果物をWebサーバに配置し、クロスオリジン分離になるようにHTTPレスポンスヘッダを設定してください。

```
Cross-Origin-Opener-Policy: same-origin
Cross-Origin-Embedder-Policy: require-corp
```

## 実行例

```
const worker = new Worker('./usi.worker.js')
worker.addEventListener('message', (ev) => {
  console.log(ev.data)
})
worker.postMessage('usi')
```

## ライセンス

- shogicheck-engine
  - usumerican
  - [GPL-3.0](./LICENSE)
  - https://github.com/usumerican/shogicheck-engine

## クレジット

- やねうら王
  - yaneurao
  - GPL-3.0
  - https://github.com/yaneurao/YaneuraOu
- つようら王11micro
  - yaneurao
  - MIT
  - https://yaneurao.fanbox.cc/posts/12761272
- やねうら王 標準定跡
  - yaneurao
  - GPL-3.0
  - https://github.com/yaneurao/YaneuraOu/releases/tag/v4.73_book
