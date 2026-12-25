Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798220388;
	b=BAAl98OnzpPmLrfwQwuoX+gzP3XX/R8a3lpAvcT3K4Gf+3i0ULU7Sxe2gdwgIX3KFrRK
	 KAMKKyMLfWUBpTrkFdrUoQdneOCyi4fTv73FnPW6ouI4gH+nf8BCw3tHCodyDo+tzGX1c
	 Thck5Y9IKVwNgDYS9bhBRbqlrefPjpPQappiUuLHMisExipk0IOp88BfNxYLm0oUCcgB/
	 ptG8yxwZKxYsjh3xApXCD5m2bFRxxfH3/Yo5wvP8pysJAq0JnN+FAMESf+nAoyHzdQ8tX
	 O8KVcInNUTk5DuexJB3n5RoZ9ZShcDWp9121Rsu+udYTVZMx0qwuu1XjJaAZoj9gDVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220388;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=hl37B3P1DKmucwDuXaHJcZd55Jb1G8SaZs7Re+82q+0=;
	b=uHUzvedf9IUKlQuqL4tmAFi7PjhlmDOMSzGiRLrouC7VLLMhjioIkj6lkcQ9VOchxOmC
	 DOumu1YOHlN7cyIqQLqoJOuJV7jJ0MNVlePyy2SzbwkrHVS2zOabLAKS2AFdUuDzr2X6S
	 irTKFpcO+jH2tSB6FfPc26sp+GR1LjqEMEzSlingON/Swi1v3FtwLDRb0NRHAKXCzotfG
	 B+EVSn7tODOvHKIOOO6f686+xO6CSPeLjNN6eQTsNzY50YXYPowQCJKNR8fGOVpWYirbY
	 ASiXj4dE9mi8AUMskYLGzqM/oT+dKL2Y3VCKHJ6CyTBlNeSn3TOJlQtuWKdhSicxetQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uB5A2jya;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.80
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013080.outbound.protection.outlook.com [52.103.35.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38C0606A31F;
	Fri, 25 Dec 2026 17:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uB5A2jya
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gp/ud0fKEaLzyM9FefaXjtPKnF3VJiK/rWQK1NP1Z3QYaS+XyFjeBnm6PvnCHuSKqhlX2XQfIfoCpCAP37r1syi/v2ij1v1nBYvL+hoMA9P+wBST9CeoSPguD3rCUOWdsIPWSQG80yodt1YToPjNJNP4M5TlYsgIxseB3WtIFvD8Acujq6ftP24VHedpq1yDpf1o6RFkA+IibD8H+6SrQSB0xH5njiLS5inaysadFMa1zgias0maWN8munDVc0BMmUwcJBLExqwsckq//uguKToOwx/YHJFcJ8ZkN8gtZL5VelXWHdbw2NjhNRPqaBH3ohnHqeJxtJZOzySB1+pE7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hl37B3P1DKmucwDuXaHJcZd55Jb1G8SaZs7Re+82q+0=;
 b=vVQh9HSP+fd92ETfOjuTZi9ls5BhtmiE4imEIjvk8xUWdWChnh26wgBwKo/NBMVK4b21RFsVDOa8QrXvIICNGD54jxKdoOktG2UZs3p1q+9YE2Wt+/NwgHNhcs/kwyQnrECGSU9Wy9cXuuknT6Pe4fYZSW+zVDara12vFKIhVrEaHW7RiFt5BiYsqDr+AlHSCenEoSswQqbdDy2itnif/RhFLPbeEpdLVqt0BX89x7oGRiQKexrHFZtAuiFPldiDahNJ0GzWop8ci6H45h1etNtzSCQAA83n3ufIUFMRKN9wphkxARVT1y23Jf7gaOdq4XQdT2cgc9i/u+Y6ChDSdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hl37B3P1DKmucwDuXaHJcZd55Jb1G8SaZs7Re+82q+0=;
 b=uB5A2jyaE+pkLcGV3SmmJkZPqXLOXN4Y0SLzFZhSDTfrIBDpbZ0beV6hemN2bwp5h8TfsThmsMwj3N56JB+/JzBnW+HJw/ttAdsMq3PVuTGhH3cBzrI61btBmFd0dJ5eYLRcu9iU9N/kSl3T5Ys1XoWvgMyX98hE55HD33ITliqJFFXRcJ26L0VcJu7dLEm+tfJkL48ofuqG2UQL4NZ0upve49tU7Kx680IJ+4+r+waDu6C9rem76OiFJpGTRLO/tXzabkaHTxw3tYsMg43ZqCH5xzDzkW1808Bqq5gCmjNT2mYZqX0VeIC8tv95nc8HX/D/3TCFZ5xFyFUTilhtgA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AS8P194MB1973.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 25 Dec 2026
 17:39:44 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 17:39:44 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
CC: Steffen Trumtrar <s.trumtrar@pengutronix.de>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard Cochran
	<richardcochran@gmail.com>, Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"eperezma@redhat.com" <eperezma@redhat.com>, Jason Wang
	<jasowangio@gmail.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
	Eric Dumazet <edumazet@kernel.org>, Andrew Lunn <andrew@lunn.ch>, Simon
 Horman <horms@kernel.org>, Kory Maincent <kory.maincent@bootlin.com>, Liang
 Chen <liangchen.linux@gmail.com>, Heng Qi <hengqi@linux.alibaba.com>,
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "kernel@pengutronix.de" <kernel@pengutronix.de>
Subject: Re: [PATCH net-next v5 2/9] virtio-net: zero the whole tx header
Thread-Topic: [PATCH net-next v5 2/9] virtio-net: zero the whole tx header
Thread-Index: AQHdlJbt0bm8myqdQEKat64rx/ztEA==
Date: Fri, 25 Dec 2026 17:39:44 +0000
Message-ID:
 <DU4P194MB2971BF8DBCA2E31C43CB7F8BA725A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <20261112-v6-7-topic-virtio-net-ptp-v5-0-7ab67b572f4f@pengutronix.de>
 <20261112-v6-7-topic-virtio-net-ptp-v5-2-7ab67b572f4f@pengutronix.de>
 <20261224180632-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261224180632-mutt-send-email-mst@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AS8P194MB1973:EE_
x-ms-publictraffictype: Email
client-request-id: d8edeb75-eabf-4abd-80f9-af47b773548b
request-id: 49351d4a-467c-4d0c-2e7f-08df62ae103a
x-ms-office365-filtering-correlation-id: 49351d4a-467c-4d0c-2e7f-08df62ae103a
x-microsoft-antispam:
 BCL:0;ARA:14566002|22091999003|24121999003|15080799012|37011999003|25031999004|55001999006|24021099003|38102599003|25010399006|31061999003|8062599012|8060799015|19110799012|51005399006|261223233016899003|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?YU55Q2NJb2hRa3Uyck1hVjliNUZ1bHRrSHR3Y2ZyUi81RDNiSE14UXBwVmw4?=
 =?utf-8?B?TXZHejd3Z2ZsTGE1dVRKeDJBRDYyMkxCVTVJckVzZ2U5eDMzL2FzMjRpMEpU?=
 =?utf-8?B?WDZMMzhnVmlQNXFvblBuWm5iUG9IQTBZVVBPMktUeVJsZTM2YjlIVG5vY1k1?=
 =?utf-8?B?dzBhclFDTERJd1FJSVdsbkEyZVVCM000cUFac2dZOTUxSmtGaVlVQWZaOEZB?=
 =?utf-8?B?MkpmK3hidm42dSs1YnloRGxOWkk0eDZpNmFiYWkrU0FqbHJ3bHMrUnlnemJQ?=
 =?utf-8?B?a3RkdzQrYnJyT3NnKzl2Vy8yWXZicGZXU3dQZGtTOWFyRk82aVR6cGowbHNT?=
 =?utf-8?B?VmNha0NxK1lZYVNnUHVrbHdhdGw4R2YvUEVoWlBkRzBha0s4bi8zWFgwakZH?=
 =?utf-8?B?S28xSmFvMnpRVlpqcmlPN3ROVExxZFh6c2M3VkM1LzlIRnlSaVVMQzZEU3lv?=
 =?utf-8?B?cGtWb081S3ZUS1R2Y0xZdzV0SjEwT3dxczZrakR6eE8xNEgzblFpTHIxa1Jt?=
 =?utf-8?B?UFp5Zlo5NjB4ZFJCbkM0bFowTEF6M2I3SEpCdEVBS1g3N2x5cEJ4OG5TRk5r?=
 =?utf-8?B?Vk43ZjRENGdGcXBFc0JOZENZTW1GS0FYek40dm1hNzZZcTlWNVhMQkRBb1Jz?=
 =?utf-8?B?YUd1VU55VFI5MlRUMCtXSVhoUFQxZ0F4MU9USVJwcjlmM1hKcEdTc2IxS2NY?=
 =?utf-8?B?d00rVWx6TURRM29wczVJa0MwU1dieHNnSzM5TVR2VU5PVExOQkl3Qkc5VTVh?=
 =?utf-8?B?NDJnK0pSeld3dG5ibFYwenRrcER3OWtZUmZVUFRyYW5wV05RLzRCRXppNEpX?=
 =?utf-8?B?Tnh6eWVoQUVVUmtMeEUwR2xuV2NHcWZTc2NNVTdlU3lTQWFvb2FXaVBtVHVQ?=
 =?utf-8?B?YnVhalBLVTMzUmdXMG5LT2RUTiswUUFiWkx6ajBmclFVS2txMGZNSFhHSVlY?=
 =?utf-8?B?RkFmbTlPWndYbW5vRVBTUndGckNmeWJyRkgyYUtxZnJtMlpxcUduWTlRYXA2?=
 =?utf-8?B?bXlMWUphT054MnFJM1VKRVdpOUZjRlZMQ0JWQnNLT1JKemZsL3FHaGI4dkY3?=
 =?utf-8?B?WXBnenBNdElvTmtUczBrR3o4MlMrcWMvUk5naEJQdVhMb0FaaUdkcUZLbm9t?=
 =?utf-8?B?OExKNEUybmxvN3pxTC9vbWpyaXN5OUpvT2tVL0V3ZUJ6UGdnU1FGci96cDBH?=
 =?utf-8?B?eUd2ZGRqL3ZVRXFsTFJ2cTRNOHU3RnYrWWVRT25BZ0ttTVBXeE9HdE9xMTFi?=
 =?utf-8?B?VkhzcEp0Y1hlaHV3WWhmR2o5bTRsYUxJamlqTCtQdWRNKy9ZMXN4cmk1bVZH?=
 =?utf-8?B?OGJTSFVaTUVwYzREeEd5TWN4Ny9BMXpPL2F4QzF2aUswUThiMTdKR28rNkZq?=
 =?utf-8?B?UDNQalZYNml5SElqeEtCMmMva1d4YjhDRXlCa2JKbUxNWDl3QWhXV1E4a3dw?=
 =?utf-8?B?WnlLR2NXdVM2MC9yWkF1bk91L01OaE1MQXdGOXVmcnIraG5wcUVKWU1WS21v?=
 =?utf-8?Q?oQTPP5dA5VXeu+hCVsTZPSfpu87?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dmJacFdEdnNNQVdqMkpYbVNKQjNIVk1XeWFFdHBnOGhhZ015dEJRSHV2cmgy?=
 =?utf-8?B?Rk9xQXgwaCttcERKZ0dVNlVQMUpHREorVEY3a0xWb3d2SHRrRWpxWXRkTmxu?=
 =?utf-8?B?TWtHWU9ieHRzbk9DTmR2aytNdy9LbkxzT1pSRnJLaTVCUDBoV3BCVDIyamk1?=
 =?utf-8?B?ZzVTVmJobHRlOG9YSlF5anVSUDhnOVlVU3Y4VUIvVWh6cnFMUDB6dm9zM2VT?=
 =?utf-8?B?SlRMblBMSlBZOUh6RW5UdE9uUUt3TGVERDNHcjFLb0dQOHA3Skc5WWZsN2FM?=
 =?utf-8?B?WElFc3l1S3pOanMrc3FjUDlERXZCWVZLL2JOTmY3YnNnOFZpKzhsZTFRWGRq?=
 =?utf-8?B?Ukx5YUpYVTZkVC96Nll5TXhTSERYeG45SWVBTzk2bzM0VVpoZUlmRWNIcEFh?=
 =?utf-8?B?Q1Y1RFBjM0lzN1VZQVNtMlZQRTg3SmtxNExyMjVDdjB2Q1I4YXJndjg5U2gv?=
 =?utf-8?B?WFAwTW9Jak10VHkydkRMMkRxUmxqNmxQT2dHK1NCOFVtcVh5SFFvcDl5VWw2?=
 =?utf-8?B?blg5cXlSeldsUHI3cmJsYWlxdyt4YWVtQ24veXNNeWtOdmtweWxzKzRkZUFq?=
 =?utf-8?B?azJMZDF2NXhvbHIrNEF5ZWxKaWZVdnpTK0d1RVNaRFdmMnhvajdOaUFXU2tT?=
 =?utf-8?B?UExXcE0xUWRXWVlNQ2J3MVFmU0pFbEg2YlRXV3ZORDZNVko0RWhzVVBkbkVT?=
 =?utf-8?B?dTZ4b1d5WURadXpMblNNUGVnZFhDN3cxVEs5bHZ2WVMvUlZaUEQxOC9vUDRB?=
 =?utf-8?B?b043ZkRSVkErd3pxN1A0NXJ3MnhwY0pjeXFpSHJ0citRV1NSZVVDZStRaGxu?=
 =?utf-8?B?SFBxNFpBT00zVFBQN1EwUkpZUituQzJKYUtyODhXU1NocTJFb0o1UVJkNVJS?=
 =?utf-8?B?TTVCSkpGSG0rWFprbzRPRjVDLzJaWWJac0JBUVlPZHdCaUFvNDIvdUtmNjZu?=
 =?utf-8?B?VC82K2VFSCsyWENHQTJ5VnBjRk5IdUJvM1IwWDF1L1dndHVnM0Z0R1RYWmRl?=
 =?utf-8?B?TkdGYXVXaytxeUFKbDdYTEgrUFd2WWJZZFJ0R3BzN01pcytJRk1xSC9jRWhR?=
 =?utf-8?B?UEZ1b2dsQmsrWnl1Vy9NQWZ3SHAvcCtOa0VLOUQzZFJLL3ZWY0tqVDc2aEtE?=
 =?utf-8?B?VXYrZ0ZGWHE0Q213cGdKOFdmUmxBcWd0aDQvQU4veXY2ejliMStPd1d2RVVW?=
 =?utf-8?B?TUdNK0N3eFdiSkU1d1ZjRHdMb0hMZmQ5VWcrSzQ2bVhCQUxIb0RvT0tZV1ZQ?=
 =?utf-8?B?Q1drN0llU01lN2ljL3pmWlV6SUREZDdWUyt5ZkZiRkdxZ3lHa3M2V0FxazRu?=
 =?utf-8?B?ZHJVRWU4TjFyVlBKOGsyUm0ySm5FN3lIWGJyL3F1Y3Uza1JSOWJMLzJ1MWxx?=
 =?utf-8?B?cXJYY2ZQY0Fsb2drQnU0ejdYSFNYT2tPWklaanllckZJWDNKL3FKMlY5YXdL?=
 =?utf-8?B?bjh0WjBVRnczUmIyc1FsQXZRVWtpUmZ2UzJlNWtJTWdQbG8yb29kYkt4MFBO?=
 =?utf-8?B?cHJjTXdzNnZSZ3NSOEx6VW54amFzYktQWmJjQzk2T0pVT2phTlVsM0VZL1hK?=
 =?utf-8?B?WThETklSQnN3MGdRdkZ4VCswT3k0Nm1DbjhsYkFVbUN5TFkzRk81RENCZkpB?=
 =?utf-8?B?dUpDU3hWY04vaFlHTE1sVThsZkhRcmJSZm1ROWpkN1BrUzhZVld2bmR1T3FO?=
 =?utf-8?B?VzZrZUtrSWhRb3ZRMml2L3c0R0hLMjJFbC83Q25MN1B0a1ozM0gxRGw2OGYw?=
 =?utf-8?B?NGl6SWZ3Zm80ZEZvUTQ0Yk9OUkVsUEc0cnNBbzNJV0p3cHVkY1JqMVZpN2Iz?=
 =?utf-8?B?amxNb293enYrNEsycC9PY0RXWlNNek5WYi9DVTA2R1orbVVuYzlLcHNKZnFL?=
 =?utf-8?Q?ipQm7BWP2CA6P?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B84B6FDAC8252B46BB5F4F9322819B9F@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 49351d4a-467c-4d0c-2e7f-08df62ae103a
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 17:39:44.5478
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P194MB1973

T24gVGh1LCAyNCBEZWMgMjAyNiAxODowOToyMyAtMDUwMCwgTWljaGFlbCBTLiBUc2lya2luIHdy
b3RlOg0KPiBzbyB3aHkgYXJlIG90aGVyIHVzZXJzIG9mIHZpcnRpb19uZXRfaGRyX3RubF9mcm9t
X3NrYiBub3QgYWZmZWN0ZWQ/DQoNClRoZSBvbmx5IG90aGVyIHVzZXIgaXMgdHVuLCBhbmQgaXQg
Y2xlYXJzIHRoZSB3aG9sZSBzdHJ1Y3QgYmVmb3JlIHRoZQ0KY2FsbC4gdHVuX3B1dF91c2VyKCkg
aGFzOg0KDQoJc3RydWN0IHZpcnRpb19uZXRfaGRyX3YxX2hhc2hfdHVubmVsIGhkcjsNCgkuLi4N
CgltZW1zZXQoJmhkciwgMCwgc2l6ZW9mKGhkcikpOw0KCXJldCA9IHR1bl92bmV0X2hkcl90bmxf
ZnJvbV9za2IodHVuLT5mbGFncywgdHVuLT5kZXYsIHNrYiwNCgkJCQkJJmhkcik7DQoNCnhtaXRf
c2tiKCkgaW4gdmlydGlvX25ldCBwb2ludHMgaGRyIGF0IHRoZSBza2IgaGVhZHJvb20gb3Igc2ti
LT5jYiBhbmQNCmRvZXMgbm90IGNsZWFyIGl0LiBGb3IgYSBwYWNrZXQgd2l0aG91dCB0dW5uZWwg
R1NPIHRoZSBoZWxwZXIgY2xlYXJzIG9ubHkNCnRoZSBmaXJzdCAxMCBieXRlcywgYnV0IHRoZSBk
ZXZpY2UgZ2V0cyBhbGwgaGRyX2xlbiBieXRlcy4NCg0KSSBjaGVja2VkIHRoaXMgYnkgcmVhZGlu
ZyBtYWlubGluZSA4MmIyYTJlZWJjZGUsIHdpdGggQUkgYXNzaXN0YW5jZQ0KKENsYXVkZSkuDQoN
CkphbWVzDQo=
