package
	[
		WsClient,
	]
	{
		pf: platform "https://github.com/roc-lang/basic-webserver/releases/download/0.22.0/BM2BUXA8mwbcoKPUfRV8cLtsUdnsSBPwjNLPRUJQAQ7Q.tar.zst",
		# TODO(release 0.0.5): roc-websocket 0.0.8 is not released. Replace this path with
		# the 0.0.8 release URL before the bundle (scripts/bundle.sh stops on a path).
		ws: "../../roc-websocket/src/main.roc",
	}
