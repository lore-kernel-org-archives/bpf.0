Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796111047;
	b=UEly2XF/ueUYMuBP2Z3t4uvu6+pfBzlXEGSzwuTkBCO1GnHbj1X3unlOjbAcJOEGkVQK
	 7wqJdMGlQB/wmGkE/MbitBRfdxA7iI1mOUT4z6ue2snDkozBjcFtR/OutHNjD0JZyeeIg
	 Vmje5TEiy2dkABZGh2+IylMD60/4gmCEPIx32NPT9UZCdPjVDGv5htKp6H9wTp7HY8YoX
	 XEmF1a/PqFj3ZgeJgt1VNJpUS081oJmMoqwzB0RACMRYMLrX4FuQs3KRkzw1NZNl0ElvQ
	 6jUognUZlxeguFd/6ogj78zOFj2PcixEEooJ4k7szdH7ml43E/3e3MjwRCgKj9FwypQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111047;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CwvZxLLJaxkgx0JWmumgAlu00Et/PJ3Vo2ezS/LokG4=;
	b=vmEjuqvDB29gSry+Wet1MxjFt69N2FN3yTV/KVAAi+ukuCDu1cNBe6mDz5dStU+pzxCG
	 rZEICJNktl++EW9fov5fW9QqHtOFxdxD+cWKWyJZ1FR5soc/N8vSSH/s+6asas9LAmEgP
	 /Ff52j3kO3NiZvbJOlZ/oK+jndg3qg5NflMzQaov/FacTL3ACeHeX5mwfGsOo6EXdw7IZ
	 i1WLREnrv8oAqCwDx4RMJoQ6QZTMiFXywQk8+9QBylFKHsr28ZfmoSE8HdwogarFb8bF5
	 Qz2M4bhbX0JEgFhH00hb0oHsUzWi2hBjb5WKxKWbLcflVUoVruFghGUnkankQyGssow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aweta.nl;
	spf=pass smtp.mailfrom=aweta.nl;
	dkim=pass header.d=aweta.nl header.i=@aweta.nl header.a=rsa-sha256 header.s=selector1 header.b=ceZ8dQgr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.94
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020094.outbound.protection.outlook.com [52.101.69.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D752606A320;
	Tue,  1 Dec 2026 07:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D752606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=aweta.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aweta.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aweta.nl header.i=@aweta.nl header.a=rsa-sha256 header.s=selector1 header.b=ceZ8dQgr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y09bNFePugcBfjqOum+YKbkFOY5liD3Kh1czAoI2j5cGRyL4uq5eSaIbARwe9gQFl3BqirPJM4k1rt2OjNzepR2NQWqdxbeFy1n41iFGmY7ospc0yYBV9OScYPR4YlYtJDm1JknPp6XVicz2dP3obrPIxkJzMbv4jGLsD/5rO/KsoI6oUuS7B1HeK2BbIJysQVyS90z9c3juKRXAQS1GXVLtbi5N1GBrJBsqSIa4xrw/IYCU3qRJHcSAyKl/gvHezW0EoKY27inYQ/14dtj5M56FS0FM6n+4bk3jcIql9eFuWJaezfhZpy+NZfqDenH0F+ujMHobdGZo76o1K4XpkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CwvZxLLJaxkgx0JWmumgAlu00Et/PJ3Vo2ezS/LokG4=;
 b=aiBBkv/IQwr7160n22HUIJcJkpyPBsMX8NwJvwzNZtfDEOk2jvBOY7tpjGyBVey8FhAYekxmT55nDO5Bc2KiDWeYfUYfNPJ5lKrWKh+hdrCdhBf5Tn+IYyBew6253bbn1j5t2muznTGpEroTKjA++ITzIQOsOWaum/16tHuWyE9Dq2WEDkyXt4yf1i0ILfORKzqDhcLT2Rl1QN3ZiNYLEyzbgzednzDTF9NSWf5vGYBIwefFUgE1frAbD4jyFvwJ0B+/RgAbU6CjkyVD+5II7RozgsprwRj7gaJ1kMrqyNbTRLYw95XLTSzjnfsVgrSbDUbL56jncxQKpcXg0iID5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aweta.nl; dmarc=pass action=none header.from=aweta.nl;
 dkim=pass header.d=aweta.nl; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aweta.nl; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CwvZxLLJaxkgx0JWmumgAlu00Et/PJ3Vo2ezS/LokG4=;
 b=ceZ8dQgrRPkV+vzDtY9PPNTli028Hsy7r9RtimjWZOFPndp1/57fsxTange02OIFeGJhUCLJOlbgw8wIEM57owI8drdwe7pTgyrtuSs2JfTvfUFB0WWrjB+IuN2jT7GK0hAsjZm9RGuVmvm13ost/Nw+1eco+IrafSx+PvQSCqumEF/0QWnvvn2XTSDY9jIaomdB2JE6ssi+PGvNuVmyPo7LtDwW5MN5+wnoXOx80wMSC2ZRbl9uXS886eAU4acDYXQ/awR9hQfZXYcvYDC4oeNY/N0faLwQ2+W0zm3lkct4vZ5c3HEdGKc1INY5FMXE1IGdpAyFxI8UjolI0Nwj7w==
Received: from AS5PR05MB11020.eurprd05.prod.outlook.com
 (2603:10a6:20b:67d::13) by VI0PR05MB11522.eurprd05.prod.outlook.com
 (2603:10a6:800:245::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:44:01 +0000
Received: from AS5PR05MB11020.eurprd05.prod.outlook.com
 ([fe80::2dc4:6bec:d87e:3492]) by AS5PR05MB11020.eurprd05.prod.outlook.com
 ([fe80::2dc4:6bec:d87e:3492%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:44:01 +0000
From: Tjerk Kusters <tkusters@aweta.nl>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
	"przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net"
	<daniel@iogearbox.net>, "hawk@kernel.org" <hawk@kernel.org>,
	"john.fastabend@gmail.com" <john.fastabend@gmail.com>, "sdf@fomichev.me"
	<sdf@fomichev.me>, "sven.auhagen@voleatech.de" <sven.auhagen@voleatech.de>,
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "kurt@linutronix.de"
	<kurt@linutronix.de>, "sriram.yagnaraman@ericsson.com"
	<sriram.yagnaraman@ericsson.com>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
	"maciej.fijalkowski@intel.com" <maciej.fijalkowski@intel.com>, "p@1g4.org"
	<p@1g4.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net v7 3/3] igb: do not split AF_XDP zero-copy frames over
 several Rx buffers
Thread-Topic: [PATCH net v7 3/3] igb: do not split AF_XDP zero-copy frames
 over several Rx buffers
Thread-Index: AQHdeN/Z6t3g+MVd9UqfwNURgL7KV7c9HD2AgArBeFA=
Date: Tue, 1 Dec 2026 07:44:01 +0000
Message-ID:
 <AS5PR05MB110206F50BBC50AC8C87BC94BB94D2@AS5PR05MB11020.eurprd05.prod.outlook.com>
References: <20261120-igb-rx-ts-fix-v7-3-63b03045978e@aweta.nl>
 <179551973728.3135.7219099542453397459@kernel.org>
In-Reply-To: <179551973728.3135.7219099542453397459@kernel.org>
Accept-Language: en-US, nl-NL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aweta.nl;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS5PR05MB11020:EE_|VI0PR05MB11522:EE_
x-ms-office365-filtering-correlation-id: b3a33527-54b5-4531-4863-08df4f7eddbd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|38070700021|56012099006|261028144727099003|10067099003|261021121427099003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|22082099003|18002099003|4143699003|5023799004;
x-microsoft-antispam-message-info:
 HwKZfOE+IyN8acbONd1A9zni9yp8510oRqSoZLt+sH9w0b8zbSQJ4qVtwHv13j8FVzewXmRjzRSUlbe5vsGPn5TLAD9df0ux1y0Hw9CsOkK+2XQbUNcFXQrYIE51EE8IwYJ5wVEAmcygz6fUBFp8UNYzkmu9UJaPApKn1sQGZZAEv0AEByjcjwJPy/aLvjuxL7HRDmsxPVGKmJguQpx+O16s+cP819XRhj/bZPfMD2nsaLVdlnsbl6HyYSf3E+zvIzsUhimBEQuV2uX1v/TgF6mz0yGY6CG9Cj4uj2uRCuxtZqFluVTiK2KS5IljaP4/xfCFpgZNHTqqYFSqI+IXEuv2nodLuNmqbOA7gXZU7lGLoMb7t3tBZQ8iH3x03074wYChV2OkQ0+G3zfKz2JwjBgWz0y4kY9kwu+4WSH5mpPMN6M2ztJeZqSJ83otDUEE81BxN26El4rRX6N1y1qmpv23c73S0pxs/8gsumgV7zLdh2kEK5JfMDTAEzK08rr6DeYAzWDvqLgnri/fzg9IedCenGH0xtt5lN4jw5Wcvtph4NK1PIz8k6pdqlRJnJyaQUDZArPghCmKKWkpGQjcmdwRZOtN0rrJQiEPPbcmpGpjdYaQtfQG4dRo4ToUR1kzsstPkos8pTiaKnlXpqzGQPLdehvF0PK3BSc3YrExmOF22ZKQAjX9qA0iTzK8f3s6fZjzQ7hx/ueyPtfV1BpI7Q==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS5PR05MB11020.eurprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(38070700021)(56012099006)(261028144727099003)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(22082099003)(18002099003)(4143699003)(5023799004);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Vkpaa2ZRY1dCaEt1eXV4S09oM3ZKdVFaWW5VME85YUxYa3UrMEN3UDNhS0Uw?=
 =?utf-8?B?VC9WV3JFdE1SaDBsNkhKZXpNRGpPY21OMG1WajhrbXl5NmdkVmxZalNGZVY3?=
 =?utf-8?B?dUJPSm5FbTJJcnArUFhkdUZTaWRxaTJlREY5MVFVVUhITS9JbjhhLzgrLzBs?=
 =?utf-8?B?THNQb2h6WHJ0WDBwOUR0dlpBM2lUejRYWkgwRWJkR2E2Yy92L0VUN3dJWjVU?=
 =?utf-8?B?U2hjdDhxb0pYK0RPNllFeWhMNERyaG5JRWZ5KzhwaHNhVDBJQmtrb2hkMWtY?=
 =?utf-8?B?UFpTOWJ3UkUzOE84QVJRWWlFa0JvM1lxRGJmM2NNN3pQRDlSa2F2eXNxQVhj?=
 =?utf-8?B?K1p6V2pTOFlwN0lwU040VHdFSDhYUFVrWmNvZmYxdTdUY1ByR2FZdzZTKzBO?=
 =?utf-8?B?OEQvOGZUbnQ3NVIxWXFHYU9FczZ2OTJxNjFnN2trSGlQU3R5cXBRWXBIa1U1?=
 =?utf-8?B?dWpmeDZBOUNHOXBDRjZoS29zSjBMYStOTmZkZnNQUGVoWlhwamljMHdLc1g3?=
 =?utf-8?B?a0VINjF1bloxcUlHcnpSTnI5Sm94OXAvZXpSVVZ4cngyQlRSWXpjbUc3NElo?=
 =?utf-8?B?WEZ6eUdDMTEzWDlVVmU5bnQwUWgwVEpkU3hBa2ZJelNzUmNEdml4bHdGN1hC?=
 =?utf-8?B?K3BRcFZVMi9pVkZJRnNIRDJ2azBmVFlmTGFoQnF0MHgzSXlpRVErREk3MDRa?=
 =?utf-8?B?R3JwVUZCN01SdDUzNWxnYUVJb2hVRkY3aDgrZHFieFJvNWRrUk9Pd3dWNHZ6?=
 =?utf-8?B?bW1OV2FYSkxnbnJ0dkdOeGdJQ1pTWUhFaWt6UXJjckhWR3ZQVGJEWWUvRFVY?=
 =?utf-8?B?MDVuNUpTT1Z0K3F0Nm44SDJtRFJqLzY4QmcrQUdBNGZ2Vmd3Kzlva1k1NHhp?=
 =?utf-8?B?VnVSUFN2RDhDUXNvZitMMmxTaHVDTVd1amJaQjROUmNoelN2UEgzS0wzbzhW?=
 =?utf-8?B?dDZORktjSEo0N0VodG5qTHo5TXJLMGJBcWFFeVFaUHNhV2FIWGljd0lrdGhL?=
 =?utf-8?B?VG1CZzdPQjNkM1NkUHFJRHE5Wi96UDByaWhyZU9SQXFIem84YVZuc2tYeTJx?=
 =?utf-8?B?NXlnanFGUEd0RFZoSy9DSWx6cU1zRUtiRkhSUzcyNU1PL1FYcGM1ZmVuRExp?=
 =?utf-8?B?N2lTb3R1ckppVzdDSC84UVNsNWFLekdUVmdzZ3RoeWVlTFlMdS9URTJDYUxu?=
 =?utf-8?B?a00wRk9Jd3MzMHE2eldBYWFzU0JkT2d0VmNMUUszNGl5Snh1QUZVTkpreWlk?=
 =?utf-8?B?dU1yZXIwNElmdW53elIydUwyb3BWclpCNFJzT01PaUVkQzVEWndGYUFiUVhy?=
 =?utf-8?B?YzU5R0dOQ1d1eGVWd3hsT3RnVjNrT1NnOVA1NEN1dGV6b0pPeGFTbGI0UE5h?=
 =?utf-8?B?aWtQRmYrbjRLdlNsVjJTYlhtMWhFTEJwTUdzZVY2WXpjcFBPSFNRTEZpZDIv?=
 =?utf-8?B?TnV5aWFva3kxdVo5NFp5Qnc3em44YnZlQVhoMWpuTlI2SHM3RnpnNC91ZGk2?=
 =?utf-8?B?djRmZkZjOEpFT0hvQnY2VHVpZUdPZ2xFYnJPWk5DL21EVGRHTEc1RDJISEpT?=
 =?utf-8?B?Qk9hQ2p1M21lWXBVb1VZWmovN051bUFONkRrZzEwSGFySHNOODM5VkdyU0kx?=
 =?utf-8?B?dUhRdWpUVUtaTmd2Um9lTUc5YitEZzQ2bXRZUTdRZCtpa3Ryb3p0Uis0amVi?=
 =?utf-8?B?bmNiMXR1OFMrbzd1Znl2bGx3Q1JjY2YrdUVQQW1lY3luVEZiVkxrcTdPbWtx?=
 =?utf-8?B?bXpOZGU5ak96WTZ0cUF5RkZIWVFqQ1FUOEpZMnR2ZWFZR3FnSlhaczBvRlpn?=
 =?utf-8?B?cmdVMDJoa3BjU0xRSEpuRVYvUTJ3cytDU1Mxbm4xdStPNWxWU21ROFFRK2xs?=
 =?utf-8?B?RHdPZG1uODZLWVIrT25Jblg4b3dMcmlBcG04UmtSdlFhUThJSTN1UnBhcWdO?=
 =?utf-8?B?SjZFKzI1WWNjdXNCQ1YzeE01VitnYlZLWGFqNGtLaVJVV2pZZnRpSFdCN1Vz?=
 =?utf-8?B?L1Vxd1A5K3hzWFdPQlpUZWdqSlVUcmhyM3lsUlN0azNVdE5lb0kxTzFTS1Br?=
 =?utf-8?B?ejRpRk5Nd1dMeENhUFdEL21rSXFCSTdlNXNCSnZ1ZmZNZm5MZ25sMHZJM0R6?=
 =?utf-8?B?MWdrZGJ1YUlkcmEvUE9oQm9LTGRDREpZN09BcUFlelpvci9vWVE5UFl1dEcw?=
 =?utf-8?B?dUlSZXF0L3h1S3BjbTZEZUhsWGxjYjZGWmJtbEhwa21uNlFrcGdjajJjYk11?=
 =?utf-8?B?eUlKUVF2SWtnRGgwOWdQaFk0dHlBQytGb3BHZnNvRHBLUmwzL0k1dUIxcUNI?=
 =?utf-8?Q?FESZfSJA7vdwFG8Kqk?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: aweta.nl
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS5PR05MB11020.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b3a33527-54b5-4531-4863-08df4f7eddbd
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 07:44:01.4223
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 6546512a-ba20-41bf-9d8d-c076dcbf6fd9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SetvAcT4rskUhqnLdOuRaetNooUtxxkO4HBoTbMGfIPy2WSzEaRoFjylLgNNeeCIcX/zgWg+1Pnja0ZHllXTgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR05MB11522

KFJlc2VudCBpbiByZXBseSB0byB0aGUgdjcgcmV2aWV3OyBJIGFuc3dlcmVkIHRoZSB2NiBtYWls
IGJ5IG1pc3Rha2UuKQ0KDQo+IC0gW01lZGl1bV0gVGhpcyBpcyBhIGhhcmR3YXJlLWRlcGVuZGVu
dCBETUEgYm91bmQuDQoNClRlc3RlZCBvbiBhbiBJMzUwICg3LjMuMSksIHdpdGggb25lIFZGIG9u
IHRoZSBzYW1lIGhvc3QgaW4gYW5vdGhlcg0KbmV0d29yayBuYW1lc3BhY2UgYXQgTVRVIDkwMDAs
IHNlbmRpbmcgdG8gdGhlIFBGOg0KDQotIFBGIGF0IE1UVSAxNTAwIHdpdGggYW4gWERQIHByb2dy
YW0gYXR0YWNoZWQsIHNvIHRoZSBQRiBwb29sIGxpbWl0IGlzDQogIDE1MjYgKGdsb2JhbCBSTFBN
TCA5NzI4IHdpdGggVkZzKSwgd2l0aCBSeCB0aW1lc3RhbXBpbmcgb2ZmIGFuZCBvbjoNCiAgZnJh
bWVzIG9mIHVwIHRvIDE1MjYgYnl0ZXMgd2l0aG91dCBGQ1MgcmVhY2ggdGhlIFBGLCBmcmFtZXMg
b2YgMTUyNw0KICBieXRlcyBhbmQgbW9yZSBkbyBub3QuIFRoZSBNQUMgY29tcGFyZXMgdGhlIGZy
YW1lIHdpdGhvdXQgRkNTIHdpdGgNCiAgVk1PTFIuUkxQTUwsIHNvIGl0IHdyaXRlcyBhdCBtb3N0
IHRoZSBtYXhpbXVtIGZyYW1lIHNpemUgcGx1cyB0aGUNCiAgMTYtYnl0ZSBoZWFkZXIsIHdoaWNo
IGlzIHdoYXQgaWdiX3hza19mcmFtZV9maXRzKCkgY2hlY2tzIGFnYWluc3QgdGhlDQogIFhTSyBm
cmFtZS4NCi0gVGhlIHNhbWUgd2l0aCB4ZHBzb2NrIGluIHplcm8tY29weSBtb2RlIHdpdGggMiBL
aUIgY2h1bmtzIG9uIFBGIHF1ZXVlDQogIDA6IDE1MDAtYnl0ZSBwaW5ncyBmcm9tIHRoZSBWRiBh
cnJpdmUgb24gcXVldWUgMDsgMTYwMCwgMzAwMCBhbmQgODAwMA0KICBieXRlIHBpbmdzIGFkZCBu
b3RoaW5nIHRoZXJlIGJ1dCB0aGUgYmFja2dyb3VuZCB0cmFmZmljLg0KLSBBIDMwMDAtYnl0ZSBi
cm9hZGNhc3Qgb3IgSVB2NiBtdWx0aWNhc3QgZnJvbSB0aGUgVkYgZG9lcyBub3QgcmVhY2ggdGhl
DQogIFBGIGVpdGhlcjsgNTAwLWJ5dGUgb25lcyBkby4NCi0gV2l0aCB0aGUgUEYgYXQgTVRVIDkw
MDAgKHBvb2wgbGltaXQgOTcyOCkgYW5kIG5vIFhEUCwgcGluZ3Mgb2YgMTYwMA0KICB0byA4MDAw
IGJ5dGVzIGZyb20gdGhlIFZGIGFyZSBhbnN3ZXJlZCwgYW5kIHRoZSBzYW1lIDMwMDAtYnl0ZSBm
cmFtZXMNCiAgc2VudCB0byBhIE1BQyBhZGRyZXNzIG9uIHRoZSB3aXJlIGRvIGxlYXZlIHRoZSBW
Ri4NCg0KU28gb24gdGhlIEkzNTAgdGhlIGludGVybmFsIHN3aXRjaCBhcHBsaWVzIHRoZSBQRiBw
b29sJ3MgVk1PTFIuUkxQTUwgdG8NClZGLXRvLVBGIGxvb3BiYWNrIGFuZCB0byByZXBsaWNhdGlv
biBhcyB3ZWxsLCBhdCB0aGUgZXhhY3QgbGltaXQuIFRoZQ0KVkYncyBvd24gU0VUX0xQRSBsaW1p
dCBpcyB3cml0dGVuIHRvIHRoZSBWRidzIHBvb2wgb25seS4NCg0KVGhlIDIgS2lCIGJ1aWxkX3Nr
YiByaW5ncyBhbHJlYWR5IGRlcGVuZCBvbiB0aGlzIGxpbWl0OiB3aXRoIFZGcyB0aGUNCmdsb2Jh
bCBSTFBNTCBpcyA5NzI4LCBhbmQgb25seSB0aGUgUEYgcG9vbCBsaW1pdCBrZWVwcyBhIGZyYW1l
IGluc2lkZQ0KdGhlIGhhbGYgcGFnZSwgYWxzbyBmb3IgZnJhbWVzIGZyb20gYSBWRi4gVGhpcyBw
YXRjaCBtYWtlcyBYU0sgcmluZ3MNCmRlcGVuZCBvbiBpdCBpbiB0aGUgc2FtZSB3YXkuIEkgaGF2
ZSBubyA4MjU3NiB0byB0ZXN0IHRoaXMgb24uDQo=
