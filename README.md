# docker-clone-private-repo

- Dockerコンテナ内でGitHubのプライベートリポジトリをクローンするサンプル

<br>

## 参考

  - https://blog.leko.jp/post/how-to-clone-private-repository-in-docker-build/

  - https://qiita.com/xiaotuanzi/items/52f72ac4a09c7efb47b3

<br>

## 動作確認環境

- 2026年3月14〜15日

- macOS Tahoe 26.3

  ```shell
  $ $SHELL --version
  GNU bash, version 5.3.9(1)-release (x86_64-apple-darwin23.6.0)
  ...

  $ openssl -v
  OpenSSL 3.6.1 27 Jan 2026 (Library: OpenSSL 3.6.1 27 Jan 2026)

  $ docker -v
  Docker version 29.3.0, build 5927d80c76

  $ make -v
  GNU Make 3.81
  ```

<br>

## 準備

- 対象のGitHubプライベートリポジトリ用の鍵ペアを作成

  ```shell
  # 例
  ssh-keygen -t rsa -f test-deploykey -N "" -C "鍵に関するコメント"
  ```

- 対象リポジトリ > Settings > Deploy keys にデプロイキーの公開鍵を登録

- 本リポジトリをクローンしデプロイキーの秘密鍵を適当な場所に置く

- `.env-template` を元に `.env` を作成、環境変数を設定

  ```
  IMAGE_NAME=Dockerイメージ名
  CONTAINER_NAME=Dockerコンテナ名
  WORKDIR=/app # コンテナのワーキングディレクトリ
  GITHUB_REPO=ec22s/example-private-repo # 対象のプライベートリポジトリのパス
  CLONE_TARGET=${WORKDIR}/src # クローン場所
  KEY_PATH=certs/deploykey # デプロイキーの秘密鍵の場所
  ```

<br>

## 使い方

- `make dev` コンテナのビルドと起動

  - 設定に問題なければ以下のようにコンテナ内でプライベートリポジトリがクローンされる

    ```
    $ make dev
    ...
    => [6/6] RUN git clone git@github.com:ec22s/example-private-repo.git /app/src                                   2.9s
    => exporting to image                                                                                           0.0s
    => => exporting layers                                                                                          0.0s
    => => writing image sha256:49e8c2091158043c09d2ccd0df59229ad899c5bad3e4eef1da2a3f4c4ca9854c                     0.0s
    => => naming to docker.io/library/test-clone-private-repo                                                       0.0s

    1 warning found (use docker --debug to expand):
    - SecretsUsedInArgOrEnv: Do not use ARG or ENV instructions for sensitive data (ARG "KEY_PATH") (line 6)
    ...
    ```

- `make check` クローンしたディレクトリで `ls -al`

- `make check-all` クローンしたディレクトリで `ls -alR`（全ファイル表示）

- `make in` コンテナに入る

- `make clean` コンテナを停止しイメージを削除

- `make clean-none` Noneイメージがあったら消す（なければエラー）

- 任意のコンテナに組み込む場合、コンテナ内で `ssh` , `git` を使えるようにして本リポジトリの `Dockerfile` と同様の処理を追加する

<br>

## 補足

  - ビルド時に出る警告 `SecretsUsedInArgOrEnv` を消したければ秘密鍵の場所をDockerfile内に直接書く、ただし本来はビルド時の環境変数として秘密鍵を渡しコンテナ内に含めないのがセキュア

  - 質問等あれば[プロフィール](https://github.com/ec22s)のメールアドレスへご連絡下さい

<br>

---
