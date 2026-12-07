Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.157
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796643350;
	b=XOY82pNgTZ+uxrSHJUwThunHumCIwHfDTa2LZb5RUN7ZdronYC2O8uqfG55zml8CFGRC
	 unCvPoEvfqM4vDrtss7PV9u1zvBKJwntTudmoswuifV3AhL6HGPM6UvugmCMLbXU0CZlr
	 fx0q7zY0OYfPSYAroG1kNmB4k+r294/WL3hMbVUFuwAUVvRFUZRsySrMNvMYhsfp9Hsty
	 ARCSC/CBSceiNh6UHn/40HIeQRZJ0Kj9jPaTWNPKurI9xFwuln8cA6dStHrAVwMnf4Qzd
	 EH2g/jCT2dSiUu7NNAQMwC+pItegMMQJ4pjbln+Y87Vd43YKQY86IhY+WH73algCbiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643350;
	h=DMARC-Filter:Received:X-TM-MAIL-RECEIVED-TIME:X-TM-MAIL-UUID:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-TM-AS-ERS:
	 X-TMASE-Version:X-TMASE-Result:X-TMASE-MatchedRID:X-TMASE-XGENCLOUD:
	 X-TM-Addin-Auth:X-TM-Addin-ProductCode:X-TM-Deliver-Signature;
	bh=Hqa7DcIS/WJAyOmmgIWuAoboBI7l216cDVh4fgcD1As=;
	b=DtVXk1B9i1GhSCkOOPIXeD50wRLkZkf6BbuA6PA3h+IbSNudDL4N6rFX8MN25EcbElK3
	 xBr+f9odmCiTqID1SXDt4wiCQlEnSB90FtL5G7N1nqHFvUQXW0Lfcd6EAJZz1v6/9eKP0
	 sbphMoxcBPjIN+bYkMFuuX2UsdZ/uWkRtIoc2slKOpxa4fZh+ebanUmvBm4l/4wsGJ4JH
	 /sJyUe0vJgjc1mqCJgtbeYVXk2zi6JH3E90eaHmqBFTBHv+YNTLuiPBSnUQecWgIgpMK2
	 9v5MSA6ahxBLXnj178UPmrUQwHGMbrRmV7l59f5a6FwMh2kM+DtKyGCfyQWTiVEw65A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=electrifex.com;
	spf=pass smtp.mailfrom=electrifex.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.157
Received: from repost.tmes-in.trendmicro.com (repost.tmes-in.trendmicro.com [3.110.59.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3340606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 11:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3340606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=electrifex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=electrifex.com
Received: from 52.101.225.134_.trendmicro.com (unknown [172.26.33.163])
	by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 9FC1FC001C29;
	Mon, 07 Dec 2026 11:35:47 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1796643340.519000
X-TM-MAIL-UUID: 49472fbe-37b7-44dc-9a39-597b32915bd4
Received: from PNYPR01CU001.outbound.protection.outlook.com (unknown [52.101.225.134])
	by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id 7F05CC00042A;
	Mon, 07 Dec 2026 11:35:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D3kjIyh3T+JwEVRCgBF0GWXyniW6h7pWYJNNN/HStYS7vcQz46R8U6pPmZuYhxCb2Beb/xmxGx37fLojEKgPz0lj7KnDILS/zdGbv02ffnHW+BMBKAUm56B2SoiNC+u4e8MwDFuL0PlXEFrYaLEYi4e3+wN3VGZvGU+mPPxQ748bOIAqZcVL9daeww5ooA78Q0lmozswfxg5ZigZV+8EdAGZikv3Y+byjCWiphOQB/Jk6iiSxENXFnXDLKDIsRXAHdDHPBaw8Dz2m4k77Ex0qRPxyKH44FVU3iO695PEC//Ize968QHpG7HrmRmiJwCgYZ2usMADG3y1ayi19z8Zfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hqa7DcIS/WJAyOmmgIWuAoboBI7l216cDVh4fgcD1As=;
 b=F4FRfeVDDaSdDpdt+iegaggAA0zBA5ibpHRIcmVgqj1ceYL6UqQOmxWY3C0BDvSow8PABKN6HimLFQp079Ud+ZVmsLNvmpUirAUUyGT3KS6BBGb4+XbyXi2dFFV7dwHT0kZ+rqL1w0gKOcFfe0YoPBCbVr6Yl3whuSOsDKyq9+7Obn6dlIa1y5R1tdyOSD59XwBrGGUMWbbd090RdIs4u7xrcoYPrGL8tI61t+Yx1RYFBaKCUSOY6scagKjoaCIYYSpdES/sZH/TQXIC7MP9utMxChAtLrpUTuTcGWVkGdQXHCw8cvXAtqub6k2cKm1a8lRFjGGD2pGdPdpyLGPKsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PNYPR01MB11639.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:2ef::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:35:37 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:35:37 +0000
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"mcoquelin.stm32@gmail.com" <mcoquelin.stm32@gmail.com>,
	"alexandre.torgue@foss.st.com" <alexandre.torgue@foss.st.com>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper
 Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	"linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, Russell King <rmk+kernel@armlinux.org.uk>, Sam Edwards
	<cfsworks@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>, David Wu
	<david.wu@rock-chips.com>, Lorenzo Bianconi <lorenzo@kernel.org>, Johan
 Alvarado <contact@c127.dev>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: [PATCH net v3 2/2] net: stmmac: retry a failed RX refill from a timer
Thread-Topic: [PATCH net v3 2/2] net: stmmac: retry a failed RX refill from a
 timer
Thread-Index: AQHdhj8UKiqAqeL5LEqY3FI7pirPrQ==
Date: Mon, 7 Dec 2026 11:35:37 +0000
Message-ID:
 <MA0PR01MB9217C91E66D2496FAF4A922BFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB9217FBE758C5792E5F413750FD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To:
 <MA0PR01MB9217FBE758C5792E5F413750FD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PNYPR01MB11639:EE_
x-ms-office365-filtering-correlation-id: 61492410-ba00-4f3e-8d75-08df54563717
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|38070700021|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|18002099003|22082099003|5023799004|6133799003;
x-microsoft-antispam-message-info:
 Ef5KzXCVW2Tzwo1AtiHlFZARGZ6E1i7+p9ha7Kf7ZRlSOPUte7vOOHB711b67g2qVAshXFvZbI4765MUyCgtMmeC7b/MlyY1C9BGgN8wkqLrWSYShxPoKxXPuBc34O05MRhSo4jVj7kk049d8gs9jnnRSip/lUc2CK3W14TaolFZc85UmsjxmLzPKhYRlBZ4ijJVUiEPrBT4LjOLL4K+BWUMN3Y/e0wKDkoRrUo2yNBm4oQhclkA3pwUP2MKqKhczt92JK7K6Rxb+qI+Mwyf2jYaqxfVRQfJ2zvahsGWzMmbCUeFDVtpawP6ZNMXTIxE4OTtkgH4wVeYcyBcobJinytQcsoKuEhPu51mENy5LRROUtEZaz+tbdhtbRhgVD5Zo42Nk2bNJAl9o8wVBL5XzNzmxwDCsRizhphKd14qfhqpg2jE8GEMEzfPsh3YfdA2hABTPYH/XtQAabRqswyI+QCu6MsUGgNNuZ5AFpK1GrdvX5U+kpkqwQ/YAu33k4HNBz7SM/kZ/dSYy5kcKV40+oGxreiOOYt0QNacIiNB+v0pSclKiEKK+AYLw747eJ6pcogU95Fyc6DV1UXz36f1cL10ob9cgiZSZFws5KMzBjq3kd2TSg8bqGL/SNq1/xx4QAbTEZ9ByhqamXQszFJquN8C7CUUL1XEP5wfW7ckdtU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(38070700021)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?+XHpdXAkvfg6/TW3rJA7owc9TLXCuiODmHa5YQuoqL4Q5VBdRPX/1ff9Cp?=
 =?iso-8859-1?Q?MtEsXTBHYcDZlnN9Jez7SUQeoB+p8HsGuv6arEonY8EhtDJnZXKi1KYn08?=
 =?iso-8859-1?Q?ommb6CNPqNs7qpIB2P7IrB97dWXdl9Agh7LLvBYXWC95/Uc1TdyEJZG8Y1?=
 =?iso-8859-1?Q?w9v7ZMBPDXKg7R8a6fo60Qvv49RxEWJ4hY31//53BmyCPGP4xQE2h6yFJt?=
 =?iso-8859-1?Q?zg84mBYfigzDT/YPHXUDxqKXFFPPlDRluXpJwh+Y0jUg22eJVBCCFZuyU/?=
 =?iso-8859-1?Q?JSxsl5mvlZ1oKCfpVzN3zwtUZf+fn81gpSq81jmYmus4ggQqlAo2EVILBv?=
 =?iso-8859-1?Q?SjaJxNLaAGSx0z8bsGv9r9RHw1qsFQa4ytoWwv6eWVJCPbJ+xxPJuj3/c5?=
 =?iso-8859-1?Q?AVWHjSXTKw4DDJY9KnisqKbOQgyfrpswh/u4u2Ht/WLv9hHhTUnSlFabAB?=
 =?iso-8859-1?Q?TkZM0Y8CIDn6I32NRqOt+z8ry9w06gxjie093/Vziydd4arV21e2MYpbq8?=
 =?iso-8859-1?Q?vewxNEG2UIeOsw7PpwkYw03b+tjHAiIzWcOuCmrriqOCLGmbRmCQVQtWbQ?=
 =?iso-8859-1?Q?lFbN4UXhy/LRUXb4T7Il+xQUmx3ghMNVMlm6mwBEt5fZEe+nrS4EtGhey3?=
 =?iso-8859-1?Q?R8ZYuRt1F1GvHhekmSE6j8lW23fedOVbhJoB2EVSY2zdsmAAESSPaMrC5A?=
 =?iso-8859-1?Q?SrwdIjn5qWHYCEOHMgX1fUsyB977fKL/EdyXdGQCVVzpCPs0EpSyLOXoe3?=
 =?iso-8859-1?Q?7LSPWy34KLIqBxhdP0HNnezLlpCEBaD40lvxCf6kSuQR5IYlPhfAYAFbOu?=
 =?iso-8859-1?Q?VMychjJpQi0xN5WXnnrnKD+ccjRAc8ktTls4Vg620XLFmAyW9LjDJa2j4o?=
 =?iso-8859-1?Q?Yntw0FRQNW65AtQx1vD6trdgpKXd/kFs7SEwITxz5Q07AOmdKt8le5JfDY?=
 =?iso-8859-1?Q?tHYBYU4HGog79IqI4UMh4Wurn+9OpM4VI12Mts7V2rz0Pm2LMbU0BSEVCE?=
 =?iso-8859-1?Q?NJ3lILEACrIRjuHsu6H9al5M7iYi/ich4vMuPAfNY2138hzTEwS6Tmduf9?=
 =?iso-8859-1?Q?5Yr3CoL0Up/iJZk/UsYvYTcl7/lltAg4i/lKBKhIDpKa5T51qGvHXhPXRl?=
 =?iso-8859-1?Q?evU+xAs3JCKU7GWCnmcLZZ1YwvAgLWr/aBQsigM7lWQ9TFl79znWhwxQy0?=
 =?iso-8859-1?Q?jK2Kdk1LvKEKcPiapDP3vv7c2O+Vx0q/jkqI+zk1i1KfJwqegOkSUlkXMv?=
 =?iso-8859-1?Q?QCdH3Ur/xJ73MUINuzdOBds3gEoziTOMALPikqGseDPWwS2eEuYSt2uvui?=
 =?iso-8859-1?Q?dKs9ud7sKxQ9TtCm/kpQEiCS0127Em72Q+68GEfKgVdMagjJ4I9hpmo42t?=
 =?iso-8859-1?Q?/XHO4pRreCrwJiNIH8PDgn6v4SlY47hQGc7dlUJdws02+t06rdfeH7+vn8?=
 =?iso-8859-1?Q?/EpaX4ZflYWkF5wgO+2afK3aOOnKAGmDtNgfak5SkkmZRl/7eLtpYWrcCp?=
 =?iso-8859-1?Q?RnpB+aRVCD8TWxLuawkH5/uGUxKqmduHUQHx47MmzIZUitb3Bl5UY5ullm?=
 =?iso-8859-1?Q?JbW63G4C/Uegf82DbSNR/R87of3gu5nnCPB7nJGde8x+ZzU3QhtBkElBgJ?=
 =?iso-8859-1?Q?tG4wby+LE0LHQyoYqucX6yZWEMyJhauliljbX/kCR9+yR8+Gbvu1X2p314?=
 =?iso-8859-1?Q?PKCzThmdl9DjUR1gx7YFxVssVOMSAefHYZ0RlSVZkhXpXWpH+Svk+9F9Mv?=
 =?iso-8859-1?Q?5Rmd4GZXhNM7CHcr6VYWofZK26Hh7neYDGDxsG8/XtXIvrS+jU/q5IwJKS?=
 =?iso-8859-1?Q?KZj2SIXzsoGSc1fUpjvuh2PzUWXxUO+qCUyMD0TA1p1Ge35SZynu?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	R1gAgtVOu1alTO/FN6Xq5FpeoQu+a/9e7tjyLInmiIwFsdcLGXI3GFtjg/VsdKM9lCSi4P/0WTPAK5EewJr9IR0t74e+J+B0yIBamJWX8B7RqUj/UAStmmaKBiLVByYIwy9oTc7Pqp3OZgVisMTgG4EJoY/7pranoAN569S5FZI1M9qObQhTzcSWTM1xtWuoSnGLNn+8YWSGrt9z/+HG9UECdZGPbSwFBSZf5cEXsFELhKC7y8v1sjue+m61Ry/GT7qYqIsxuFbelUI7igkRCFSOMpovZfFhBDapGogUG7Y57Rbr5xR0FzdyfyomrGavI0Sgcg/KKVIGjx/q8kvH9g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	g+J/E5DfiJ71V1chJIv2OCMgIUausuRY7jNhvJ7oatUdc92cdusdCCwxFmLytPa7scZLqvy0T6TV+SsLYyDiH/QtDK6rXDP7L8/kGKf1bzq/NzEfBP6hkzBK8fgG6QUodblUwxIfKgDzKupHvVyq8Z3em2/VsiRQ//Ze9hSC+H+5UKUlX7eJl3gAbcJD/SuhcLUQY+eXAJbH4xtdb3iO4IJA0qeb6Qz/Ne/3Z0BM9GTvAz1UREbpPja22XGJWFgp3DaVygavbjpr56nP/eDcxgOjHchNELAq9aTO0se9/p727hcM5dr8IqksRkRd8oLo3XLKPi6QrTFdwaEzJAABagGMK8OsUkclBK+8v1dMTqyOd8iUe+sd2GN063WJQLbvDxJGHeNR1+aTTCrs+EMxHyDlrJerqbKoS7Lb1A/l90e9eFxGOR1phBdVKMYfIRm4mYe4tBZ4eXX9v95qXoewCiqwgAlCKRLkYkG5x6tFzDu7pREPecxGQCykfSMOrPr2GxsVrWbpbaNoj8U0g2Hlko5ohN8iX+llW6mOzySW83qc7di5oVy2/pyL5pqzCsVDFvV10m00327LZggMTJYkNM6o4JUfsMCnHKNSCqP2WyY=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 61492410-ba00-4f3e-8d75-08df54563717
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:35:37.7520
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mGbEFaAsgd+L9VPoqNLWtxUcOr/LcssxmhgqV7sWznsWxrsoOS9c7l3ldx/fGU4TxCy8aLw3UoC2dcmffTi0QvbjhfHG9yUDzQs68Hlspd4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PNYPR01MB11639
X-TM-AS-ERS: 52.101.225.134-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30366.004
X-TMASE-Result: 10--17.768600-7.000000
X-TMASE-MatchedRID: 2h8CPIvSWS2cSGy4JgO+TchQ2ZMNvRp3OteHVGUMZ+CAPedCSeScsjas
	lHciyNgLP+a17NVAlr/hlAobdbKjfSQQMtD1IXx1O3Y9BE9+f5Fi/Vat3E2go9SjB015dAsHAcq
	XfI3o+U9f9r/h4xdqOoxwP4hfkrq/obIZmSFu8wt79WNb9GVwPJ7EkV3V/yv7hYygolGkg7plL6
	Akh9E3zXrNI+gVh06cynNGCB0T1czTiMzWtUAftjK5BQ5V7d0hdXI+BffqLuTKAd0YkM9ab8YLJ
	lEwoYGI6HlP/xAYcueZgYnWu7XFspJa31A3q6Wr9uL5hOvaG1JSJdgFmaKbI6FRWC8HCKx2VC26
	2OaSengxbPdspD+LKBg0mD5ur2qos2oOLgD08HyV71QrBuqvFBnxuFX+qFMCgW2eR/LMH6e8msH
	FSnNoZ2pP++wseMKlO+OcXxJspJLapKiUf+f/R5IdC0Q5JDAc3O2+pOfl+vcHCqrU0jFaDV1HPA
	VML+u5Z6U38DH4bDusLmbYOurZIpkFp9u/esa+bImvEGrHk0IXfGdj7XhjX7sbZIXDR1PKXH68s
	2i3r4235KQYQXaCqfIe+zs4pqnMV1cjta/Pnm+zWXEn7B8MwvGNvyX4oB57eDAmjlAyxX3Tcn94
	50ShCTqQqwr7Sgi5AlDh3mj7MKWSHEAcbqahiKSYFFz3IpxkyfjF8MS6pxVBRmUI+A4g/L+mYZV
	OIbiG2HlzhM3zNtn0QxOn+WLH1iojD85jfNIZqhSf773sopFxg7svMtapLiJsZ0L4JGotOvT30G
	5nOJt+3BndfXUhXQ==
X-TMASE-XGENCLOUD: 21ce972f-d62c-4606-b2f9-de355bbdc3df-0-0-200-0
X-TM-Addin-Auth: 7fJosS9wSfDz6s7iyiar659DOrC+i948JSQGbyQ/8BasrgJxSia6GLSW7m1
	ldX7Cs30REKz0zpDRgAjA6fIURoxQILIhgeR2WJr432HaJ5illjEV+HFweslyJmbl8uTy+QVnEG
	XciV64yqGcsSD1lF+LaMKoepp+RlbEkzLFJvaTTONxG83RDt1pXxBrDRbhECqgw48CyUckwhHjZ
	tcfKY+xoOGqoukIFY5AHE+aUCvOomiMh1MlTQ6P02VJjuz/UizKGh/x9kgBclm3gOvNyX3jT8ZS
	BHFOQZInRq2gF/fM2EhtrBGHiPCdGO9ouNMRYp3WmxS6MNWvxx1pOqpGWw==.nxVVi6kQeCA/kq
	npa1oFQpJGHSoTZeYOf2tJwwlW9zqQAlbJnqbsrXXkVVKD8iqaLyagO4LtkAH17R+Cai/SzXspt
	ay4ijl3sQhrEXQjlOwek7v92+rPoJVkDe9kUmgvM0gmZ4h7RUBP3YDNMU83GVWTHTR7YZYKzYdz
	5mwRYFV+hh7pBoDHJ952/C7xPQZNZypj/bF7zroUhErzg8bRugLLYIJen0Zu6zZZY9XJDMUEhtx
	5WIo79cMCCNv/6M9prlHnN3ifZGRAxtnLyyWVpC2nl/HV78ugO1SuTtBTbpL1SXAJCGsWXrKatY
	XlHeXHwpgv4DXLKltBuHRge1On5g==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 8496B6533EA2ADDC8A6106F338B26044

stmmac_rx_refill() stops at the first page_pool allocation failure, and=0A=
the refill is retried only from the next RX poll, which only an RX=0A=
interrupt schedules. Once the DMA has used its remaining buffers it=0A=
suspends, no RX interrupt comes, and receive stays dead until the=0A=
interface is reopened. Commit 0bb05e6adfa9 ("net: stmmac: Prevent NULL=0A=
deref when RX memory exhausted") describes this stall and leaves it for=0A=
a later change. It also makes stmmac_rx() leave the descriptor before=0A=
dirty_rx to a later poll.=0A=
=0A=
When at most STMMAC_RX_REFILL_THRESH (16) slots are left with the DMA=0A=
after a poll, arm a per-channel timer that schedules RX NAPI about 10 ms=0A=
later. The poll retries the refill and re-arms the timer while=0A=
allocations keep failing, so NAPI does not keep polling while memory is=0A=
short (see Links). The retry does not rely on the Receive Buffer=0A=
Unavailable (RBU) interrupt, which not every core or kernel version=0A=
enables. The timer lives in struct stmmac_channel, because=0A=
__stmmac_open() replaces priv->dma_conf, and is cancelled after rx_napi=0A=
is disabled.=0A=
=0A=
When a poll stops at the descriptor before dirty_rx and its refill then=0A=
gives the DMA enough buffers again, return the full budget, so that=0A=
NAPI polls again and receives the frame there instead of waiting for an=0A=
RX interrupt that already fired. Check for that descriptor before=0A=
reading its status, so that retries do not count the same status again.=0A=
=0A=
Found while debugging a separate AF_XDP zero-copy RX stall, with the=0A=
help of an AI code review agent. Reproduced on an ADI ADSP-SC598=0A=
(dwmac 5.20) running net, by making page_pool_alloc_netmems() fail=0A=
for 3 s through fail_function while receiving about 4000 frames/s. With=0A=
the RBU interrupt masked (with devmem), receive stayed dead until=0A=
ethtool -G in 3 of 3 runs. With it enabled, the dwmac4 default since=0A=
v7.1, receive came back only through more than 10000 RBU interrupts a=0A=
second. With this patch and the previous one, receive came back by=0A=
itself in every run, with the RBU interrupt masked and enabled. With v2=0A=
on a 6.18-based kernel, the frame left before dirty_rx was received in=0A=
20 of 20 runs, and in none without the full-budget return. Other DMA=0A=
cores were not tested, and kernel selftests were not run.=0A=
=0A=
Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet cont=
rollers.")=0A=
Cc: stable@vger.kernel.org=0A=
Link: https://lore.kernel.org/netdev/20260331195927.3353cc6d@kernel.org/=0A=
Link: https://lore.kernel.org/netdev/20260402174049.0ac088cc@kernel.org/=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
Changes in v3:=0A=
- Rebase on the new patch 1/2 (Sashiko), which this patch now relies=0A=
  on, also for stable.=0A=
- Drop the refill check in stmmac_enable_all_queues(). It could not=0A=
  fire after open, XDP open or resume, and on the tc path the poll from=0A=
  patch 1/2 arms the timer.=0A=
- Reword the comment above stmmac_rx_refill_needed().=0A=
- Link to v2: https://lore.kernel.org/netdev/MA0PR01MB92174ED1110DC61766D59=
1C4FD432@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM/=0A=
=0A=
More testing on net, with both RBU settings, recovered in about 45 cases=0A=
each: failure bursts and patterns, rings of 64 to 1024 entries, failures=0A=
toggled every 0-200 ms, a 60 s soak, and tc changes, ring resizes, MTU=0A=
changes, XDP and a driver unbind while the timer was pending. A ring=0A=
resize check and a 64-entry ring check timed out because the single CPU=0A=
of the debug kernel was busy, also without this patch. AF_XDP zero-copy=0A=
queues were not tested: on this board, a bind with a partly filled fill=0A=
ring leaves descriptors without buffers, a separate problem in the bind=0A=
path.=0A=
=0A=
Not changed: resume after a failed refill can give the DMA descriptors=0A=
without a buffer (Sashiko, pre-existing). Ding Hui's resume series,=0A=
still under review, addresses it (v8 3/4):=0A=
https://lore.kernel.org/netdev/52672e4d879760b1434a92e12f3c7d5b2287e086.179=
5096430.git.dinghui@lixiang.com/=0A=
---=0A=
 drivers/net/ethernet/stmicro/stmmac/stmmac.h  |  1 +=0A=
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 63 +++++++++++++++++--=0A=
 .../net/ethernet/stmicro/stmmac/stmmac_xdp.c  |  1 +=0A=
 3 files changed, 60 insertions(+), 5 deletions(-)=0A=
=0A=
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/eth=
ernet/stmicro/stmmac/stmmac.h=0A=
index f5c0ff3af1d2..e5e72cac8b61 100644=0A=
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h=0A=
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h=0A=
@@ -142,6 +142,7 @@ struct stmmac_channel {=0A=
 	struct napi_struct rx_napi ____cacheline_aligned_in_smp;=0A=
 	struct napi_struct tx_napi ____cacheline_aligned_in_smp;=0A=
 	struct napi_struct rxtx_napi ____cacheline_aligned_in_smp;=0A=
+	struct timer_list rx_refill_timer;=0A=
 	struct stmmac_priv *priv_data;=0A=
 	spinlock_t lock;=0A=
 	u32 index;=0A=
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/ne=
t/ethernet/stmicro/stmmac/stmmac_main.c=0A=
index 15c6fb531965..b9fa2d65dc06 100644=0A=
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c=0A=
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c=0A=
@@ -86,6 +86,8 @@ MODULE_PARM_DESC(phyaddr, "Physical device address");=0A=
 #define STMMAC_XSK_TX_BUDGET_MAX	256=0A=
 #define STMMAC_TX_XSK_AVAIL		16=0A=
 #define STMMAC_RX_FILL_BATCH		16=0A=
+#define STMMAC_RX_REFILL_THRESH		16=0A=
+#define STMMAC_RX_REFILL_RETRY_MS	10=0A=
 =0A=
 #define STMMAC_XDP_PASS		0=0A=
 #define STMMAC_XDP_CONSUMED	BIT(0)=0A=
@@ -263,6 +265,35 @@ static void stmmac_verify_args(void)=0A=
 		pr_warn("stmmac: module parameter 'flow_ctrl' is obsolete - please remov=
e from your module configuration\n");=0A=
 }=0A=
 =0A=
+/* The RX DMA suspends once it has used all its buffers, and not every cor=
e=0A=
+ * raises an interrupt that schedules RX NAPI when that happens, so a refi=
ll=0A=
+ * that failed for lack of memory might never be retried. Retry it from a=
=0A=
+ * timer when few slots are left with the DMA.=0A=
+ */=0A=
+static bool stmmac_rx_refill_needed(struct stmmac_priv *priv, u32 queue)=
=0A=
+{=0A=
+	struct stmmac_rx_queue *rx_q =3D &priv->dma_conf.rx_queue[queue];=0A=
+=0A=
+	return CIRC_SPACE(rx_q->cur_rx, rx_q->dirty_rx,=0A=
+			  priv->dma_conf.dma_rx_size) < STMMAC_RX_REFILL_THRESH;=0A=
+}=0A=
+=0A=
+static void stmmac_rx_refill_timer_arm(struct stmmac_channel *ch)=0A=
+{=0A=
+	unsigned long expires =3D jiffies +=0A=
+				msecs_to_jiffies(STMMAC_RX_REFILL_RETRY_MS);=0A=
+=0A=
+	if (!timer_pending(&ch->rx_refill_timer))=0A=
+		mod_timer(&ch->rx_refill_timer, expires);=0A=
+}=0A=
+=0A=
+static void stmmac_rx_refill_timer(struct timer_list *t)=0A=
+{=0A=
+	struct stmmac_channel *ch =3D timer_container_of(ch, t, rx_refill_timer);=
=0A=
+=0A=
+	napi_schedule(&ch->rx_napi);=0A=
+}=0A=
+=0A=
 static void __stmmac_disable_all_queues(struct stmmac_priv *priv)=0A=
 {=0A=
 	u8 rx_queues_cnt =3D priv->plat->rx_queues_to_use;=0A=
@@ -284,6 +315,10 @@ static void __stmmac_disable_all_queues(struct stmmac_=
priv *priv)=0A=
 		if (queue < tx_queues_cnt)=0A=
 			napi_disable(&ch->tx_napi);=0A=
 	}=0A=
+=0A=
+	/* With NAPI disabled no poll can re-arm the refill timers */=0A=
+	for (queue =3D 0; queue < rx_queues_cnt; queue++)=0A=
+		timer_delete_sync(&priv->channel[queue].rx_refill_timer);=0A=
 }=0A=
 =0A=
 /**=0A=
@@ -5876,6 +5911,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int li=
mit, u32 queue)=0A=
 	struct sk_buff *skb =3D NULL;=0A=
 	struct stmmac_xdp_buff ctx;=0A=
 	bool fcs_stripped =3D false;=0A=
+	bool at_dirty =3D false;=0A=
 	int xdp_status =3D 0;=0A=
 	int bufsz;=0A=
 =0A=
@@ -5924,17 +5960,23 @@ static int stmmac_rx(struct stmmac_priv *priv, int =
limit, u32 queue)=0A=
 =0A=
 		p =3D stmmac_get_rx_desc(priv, rx_q, entry);=0A=
 =0A=
+		/* The descriptor before dirty_rx is only processed once the=0A=
+		 * refill has moved dirty_rx on. Check this before reading the=0A=
+		 * status, so that a retry does not count the frame again.=0A=
+		 */=0A=
+		next_entry =3D STMMAC_NEXT_ENTRY(rx_q->cur_rx,=0A=
+					       priv->dma_conf.dma_rx_size);=0A=
+		if (unlikely(next_entry =3D=3D rx_q->dirty_rx)) {=0A=
+			at_dirty =3D true;=0A=
+			break;=0A=
+		}=0A=
+=0A=
 		/* read the status of the incoming frame */=0A=
 		status =3D stmmac_rx_status(priv, &priv->xstats, p);=0A=
 		/* check if managed by the DMA otherwise go ahead */=0A=
 		if (unlikely(status & dma_own))=0A=
 			break;=0A=
 =0A=
-		next_entry =3D STMMAC_NEXT_ENTRY(rx_q->cur_rx,=0A=
-					       priv->dma_conf.dma_rx_size);=0A=
-		if (unlikely(next_entry =3D=3D rx_q->dirty_rx))=0A=
-			break;=0A=
-=0A=
 		rx_q->cur_rx =3D next_entry;=0A=
 =0A=
 		np =3D stmmac_get_rx_desc(priv, rx_q, next_entry);=0A=
@@ -6145,6 +6187,13 @@ static int stmmac_rx(struct stmmac_priv *priv, int l=
imit, u32 queue)=0A=
 	priv->xstats.rx_dropped +=3D rx_dropped;=0A=
 	priv->xstats.rx_errors +=3D rx_errors;=0A=
 =0A=
+	/* A frame may be waiting in the descriptor we stopped at. If the=0A=
+	 * refill freed it, poll again rather than wait for an interrupt=0A=
+	 * that already fired. If not, the refill timer polls again.=0A=
+	 */=0A=
+	if (unlikely(at_dirty) && !stmmac_rx_refill_needed(priv, queue))=0A=
+		return limit;=0A=
+=0A=
 	return count;=0A=
 }=0A=
 =0A=
@@ -6163,6 +6212,8 @@ static int stmmac_napi_poll_rx(struct napi_struct *na=
pi, int budget)=0A=
 	u64_stats_update_end(&rxq_stats->napi_syncp);=0A=
 =0A=
 	work_done =3D stmmac_rx(priv, budget, chan);=0A=
+	if (unlikely(stmmac_rx_refill_needed(priv, chan)))=0A=
+		stmmac_rx_refill_timer_arm(ch);=0A=
 	if (work_done < budget && napi_complete_done(napi, work_done)) {=0A=
 		unsigned long flags;=0A=
 =0A=
@@ -7771,6 +7822,8 @@ static void stmmac_napi_add(struct net_device *dev)=
=0A=
 =0A=
 		if (queue < priv->plat->rx_queues_to_use) {=0A=
 			netif_napi_add(dev, &ch->rx_napi, stmmac_napi_poll_rx);=0A=
+			timer_setup(&ch->rx_refill_timer,=0A=
+				    stmmac_rx_refill_timer, 0);=0A=
 		}=0A=
 		if (queue < priv->plat->tx_queues_to_use) {=0A=
 			netif_napi_add_tx(dev, &ch->tx_napi,=0A=
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c b/drivers/net=
/ethernet/stmicro/stmmac/stmmac_xdp.c=0A=
index 9af9e0cb366c..c3e85ee1067c 100644=0A=
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c=0A=
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c=0A=
@@ -35,6 +35,7 @@ static int stmmac_xdp_enable_pool(struct stmmac_priv *pri=
v,=0A=
 =0A=
 	if (need_update) {=0A=
 		napi_disable(&ch->rx_napi);=0A=
+		timer_delete_sync(&ch->rx_refill_timer);=0A=
 		napi_disable(&ch->tx_napi);=0A=
 		stmmac_disable_rx_queue(priv, queue);=0A=
 		stmmac_disable_tx_queue(priv, queue);=0A=
-- =0A=
2.53.0=0A=
=0A=
