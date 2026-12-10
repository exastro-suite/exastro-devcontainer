# pythonライブラリーの追加・変更・削除について
- `pyproject.toml`, `poetry.lock`を直接編集することは、どのような場合でも**禁止**します。
- `poetry`コマンドをあなたが実行することは**禁止**します。
- pythonのライブラリーが足りない場合は、必要なライブラリーを報告して、ユーザー自身で追加を行わせること。

# メッセージコードの発番
- メッセージコードの発番は開発者のメンバー間で重複しないように本資材とは別管理されています。
- メッセージIDを新たに発番する際は、**必ず**メッセージIDの候補とメッセージ内容をユーザーに提示して、ユーザーの承認を得てから使用すること。
- メッセージファイルは以下のファイルです。
    - exastro-it-automation-devリポジトリ－配下: `API_EN.json`, `API_JA.json`, `LOG.json`
    - exastro-platform-devリポジトリ－配下: `language.py`, `text.js`

# OpenAPI, Swaggerの修正について
- OpenAPIやswaggerの定義は次の手順を**必ず**踏むこと。
    1.  OpenAPIやswaggerに変更を行ってよいかをユーザーに確認し承認を得ること
    1.  OpenAPIやswaggerに変更箇所の比較結果を表示し承認を得ること

- OpenAPIやswaggerの定義は以下のいずれかに該当するディレクトリ・ファイルのことを指します
    - `/workspace/exastro-platform-dev/docs/openapi`ディレクトリ配下のファイル
    - ファイル名が`openapi.yaml`,`swagger.yaml`のファイル

- OpenAPIやswaggerの定義ファイルは次のようにして作成する運用なのでツールで作成するファイルについて直接編集しないこと
  シェルコマンドやツールで書き換える必要がある旨をユーザーに報告だけすること
    - `/workspace/exastro-platform-dev/docs/openapi/build`配下のyamlファイル
        - 以下のファイルが元になり、`/workspace/exastro-platform-dev/docs/openapi/swagger_bundle.sh`のシェルコマンドにて作成する
            - `/workspace/exastro-platform-dev/docs/openapi`ディレクトリ直下のファイル
            - `/workspace/exastro-platform-dev/docs/openapi/paths`ディレクトリ配下のファイル
            - `/workspace/exastro-platform-dev/docs/openapi/schemas`ディレクトリ配下のファイル
    - `/workspace/exastro-platform-dev/platform_root/platform_api/swagger/swagger.yaml`
        - `/workspace/exastro-platform-dev/docs/openapi/build/openapi.yaml`が元になり、ツール(SwaggerEditor)で生成する

    - `/workspace/exastro-it-automation-dev/docs/openapi/ita_api_organization/build/openapi.yaml`
        - 以下のファイルが元になり、`/workspace/exastro-it-automation-dev/docs/openapi/ita_api_organization/swagger_bundle.sh`のシェルコマンドにて作成する
            - `/workspace/exastro-it-automation-dev/docs/openapi/ita_api_organization/openapi.yaml`
            - `/workspace/exastro-it-automation-dev/docs/openapi/ita_api_organization/paths`ディレクトリ配下のファイル
            - `/workspace/exastro-it-automation-dev/docs/openapi/ita_api_organization/schemas`ディレクトリ配下のファイル

    - `/workspace/exastro-it-automation-dev/docs/openapi/ita_api_organization/build/openapi.yaml`
        - `/workspace/exastro-platform-dev/docs/openapi/build/openapi.yaml`が元になり、ツール(SwaggerEditor)で生成する

    - `/workspace/exastro-it-automation-dev/ita_root/ita_api_admin/swagger/swagger.yaml`
        - `/workspace/exastro-it-automation-dev/ita_root/ita_api_admin/openapi.yaml`が元になり、ツール(SwaggerEditor)で生成する

    - `/workspace/exastro-it-automation-dev/ita_root/ita_api_ansible_execution_receiver/swagger/swagger.yaml`
        - `/workspace/exastro-it-automation-dev/ita_root/ita_api_ansible_execution_receiver/openapi.yaml`が元になり、ツール(SwaggerEditor)で生成する

    - `/workspace/exastro-it-automation-dev/ita_root/ita_api_oase_receiver/swagger/swagger.yaml`
        - `/workspace/exastro-it-automation-dev/ita_root/ita_api_oase_receiver/openapi.yaml`が元になり、ツール(SwaggerEditor)で生成する

