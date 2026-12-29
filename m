Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798510258;
	b=AaVwleblWh6l+a6XPIW6fI5ORJJdRLt15Hw61T0zrtMb48swQDSbi6AcrfJMcZ3YnQs0
	 h+ghwxVw0cvSREVWGc3f4OD3Arz3dDY+reXvAUyD79LIND4ysR2lq/ZiAQfDN9BM01Qan
	 DY2icxf8BWGOLZUwQ3hnlO3G+mwfTER2txXXZSsETvB0QjeNO1Xs7cm3i7hqprNVBqA2D
	 F6JUDp6w2FyWCZ3QTGN+vfjOMqunZ6Pjbw0FxaGrloRScpICFj4IVt8fxWuVBBFpSymri
	 dF3y1Rf1ptv466aVuR2jmigVRN4v3LDt8BpTisywpIV4+8NX6eay+5oHBpBkakkQpMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510258;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=6Gu7HFvdXk9ByWy8fGETb9+ZcTYmrMCtRf88LPtdBnA=;
	b=EQ4/KQxTTHN+jGvQFSy+Ofo/qnYrgV8oQcLUpE14a4rR8ESP4h+q6vsVcjWysCAS3dKB
	 8wQ/w1ybCtZlGv2xDPZHZulQVcxNP3wkB79mMhaAtFZZ1zfIhEiAQhH+nkxUv+GIlNesq
	 K2IebMQM1pwXOUVYDsydr9Q5flA2poRfIDp3HNeB3pQV9oH+qkkxiLd/0xpeA5RjAD5yg
	 KFVDQyXt4qXYTY4EPHMIX74cm9muYdniLYPgKU9dZkNXP0C+sUDQ8fb21+s9+i1ylcXH7
	 LhR8kKa6l63OGNdLfruOsWxL/0onxEmcNEle8lj0km27NwiVjpfe9qhmSxuuLF627kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hZg44c9B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.54
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010054.outbound.protection.outlook.com [52.101.69.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85237606A31F;
	Tue, 29 Dec 2026 02:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85237606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hZg44c9B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lf2bpmFp6fnRXooDf3+ZHXEHy3louWR+Z3MrDRsdnOqyKHgarqPfTIW3OVxgFgo8ay42hKAVrrup4Xu7+w9yRpRT/9SqP0HUxYI1qZHWQP+UwCanrCxyAACHFTrNCBDCQH1XccG2lgfS74cjbmpn/hOixoQyEKrfkLTc0B0tfRmpVxRDmZoW1r1R91Imumab0XUZC+vZTEuNgC+59jSIJ2deGvqU7cVcb3i1GxO+yI5Os9BpT5ko8S7O7GFMy9bzJweYdbk8j6kOBQ/O/scDTtfDOhG+DrjwQCx78UA1Gyyv5MZ0/aZ9E8JoN7KR1Ozz53jQ77wOTTtTJ8sd35y7EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Gu7HFvdXk9ByWy8fGETb9+ZcTYmrMCtRf88LPtdBnA=;
 b=DJslByneM/NXZLw9JPIICNFX43eW0pkziXRM7Wefo1SLSX/OfmPRePvpWTpAyu4czwp+kHqrR8uvN8JKwkRHKwg1gUfTKiKlJauZSKXkkkiK/YjZHTc5gqdIlrk1MFKEgwTADjlOhwKXnNubjZuBcNnbD+bYJeqGPIluexP2SypIDdkcy+jPL9eRLVqvtZxs+x0Fq/2SbTjV5XEupG22ubLHAF0i8hYGrz4vStN6NjrjgqOTIf/1BYokGC42N/HmkvVD7b1Jc/+3jQTL4QY37KMVgL6yA7rPCnneJU8IWwEobJdzggaCZyYwzlFpf+aHbzAAuf7sUKlTMfLo4WCk3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Gu7HFvdXk9ByWy8fGETb9+ZcTYmrMCtRf88LPtdBnA=;
 b=hZg44c9BhkmmAjPoQnCM6YCQknlerd1nOtxOlAWMNxVVN5i9WskqBMsONfA0bphiigsp6KwShAmr+yNU0sTXgGPCEyVnaunzA4Lm1x+f+iZKVxOM9kxhvFIReGm6TSXxgLFYPmtH240fT02EEMbggVzFqMWOlOsJAAz/0thkxm0CoY6DY5mCw4LwXFh/wkRb1faS+y9IkTxIHbwyoSzobTFuMx88LcTsFa5v58M3QZH8hGvdpRM1fVbsUO41AF4Y5g5DPM8bMzbx2//7nL0mibBQ8GhqyeFFPBSjOtwMMABTURK6Z1E+qJ647XJeuBU+OOy/Qr+pgGQATSuYD91gqw==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by AMZPR04MB111844.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 02:10:54 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 02:10:54 +0000
From: Wei Fang <wei.fang@nxp.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>, "Wei Fang
 (OSS)" <wei.fang@oss.nxp.com>
CC: Claudiu Manoil <claudiu.manoil@nxp.com>, Vladimir Oltean
	<vladimir.oltean@nxp.com>, Clark Wang <xiaoning.wang@nxp.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net"
	<daniel@iogearbox.net>, "hawk@kernel.org" <hawk@kernel.org>,
	"john.fastabend@gmail.com" <john.fastabend@gmail.com>, "sdf@fomichev.me"
	<sdf@fomichev.me>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>
Subject: RE: [PATCH net 00/11] net: enetc: fix XDP and TX ring handling
Thread-Topic: [PATCH net 00/11] net: enetc: fix XDP and TX ring handling
Thread-Index: AQHdlzefk/VKHTpetUi0BKZIjbToCrdzQoMAgAABKDA=
Date: Tue, 29 Dec 2026 02:10:32 +0000
Message-ID:
 <AS4PR04MB9338D41BB05831E3C50257A58821A@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <179850967076.3287.11280797951813206917@kernel.org>
In-Reply-To: <179850967076.3287.11280797951813206917@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|AMZPR04MB111844:EE_
x-ms-publictraffictype: Email
client-request-id: ecebd59c-fb53-439e-907f-39983690aad1
request-id: da1accad-88f4-4798-0692-08df6550f801
x-ms-office365-filtering-correlation-id: da1accad-88f4-4798-0692-08df6550f801
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|19092799006|261223233116899003|23010399003|366016|7416014|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261026140227099003|261028144727099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 AE1dUPu7Aau3TixzIEV/dvK9qcTEF+0NBU0/sPpX92es3P23+/6adgIjAcfOYS7QR755xhxrnnF4OeZ9rxGFdNsKsT7ZBbNMcs1xqrzv8XFnj8PAEkYe1EvRjTNjsoYzhPfKsnAac8hSTR/e0a90aTMpQdW10sij5bNnLNXNlzeO/AOcPi+q3R9OGitMwmUnsm6N/hT8WuQWVKTpyfEhXZYzAyde6mWBl9BYzJoZRAEVRGs3dWfHokg0dPUbEb5T0X0LMzzcRHTTeGAfx2wgCYpywcEPlsbdimRoblsIZXoCcEfxu80LkPV2mKPgCHBxItuzh68dy8tvWpS7O9J2uShxMH6hcpxm2Mo8uoec1e4ujybtCZB4aStfaAIecVM5mlFXXPVWn3kSg2hDY2zh7vkmmNhMPAN4HhqUMQf+a7o1WFf/Z0TU0vdvO4OcigVeMDkPZDpZL3mpFRIp++7F8to4ZjXwqGvTiJzzNwP/0To+93rsjq1bSKfVJTHw7dbC6JJ8Dw0Y++GBjMmcM2RK2ILBMLREpRuLu3GkNCAsMsgxbeRKAFpFsqD8kMWwiw+HdGRxV/sC8gUn7ndvqIHM1+mHIbkqu5BdhLhpq1KkrygDQOBqguCGXdKp4dj3VnuMfb6oB1C1uw0SxMPA+kQCNOrxwoqGMqagGaOwqecx1UieU0FORw4aZMVazbpWgL8Q4sglnGQHeSj1YOJvHJ1qK17RTLYNSnZV41pST59n+K4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(261223233116899003)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cm9HYzZEK24wUGNocWhHSCtwaFF1NmNERUdaOUFndCtlNkxIRDNCM0xOU043?=
 =?utf-8?B?bWpMeHR6QUNuSnhlUjdhZEQ3Mzlrc0h6cEZRWTAxWVJEbk8ydlRraEJYeDFo?=
 =?utf-8?B?SERxbisvdXMyWFBZTVhKWWJTNlY3d1RvZVhwN1g1ZlNIdUJxcTJ2UGxUVHNa?=
 =?utf-8?B?eFdoblRDVjZpeGh3VWdnd3QxekpvTjZ1bndQZytwN0RCcEU4RXMrMHlZbEN1?=
 =?utf-8?B?TFVDaWZkWXE4QmI2a3pvRkd2VHNEU0k5alc1bDl4aEhiZjVXbFdNemQ4UENM?=
 =?utf-8?B?NE1Kc0h5Q0hLSklSWWhOWDFKL2RZaFUrcExzSVFKQXFCakJvSHdrcFhPSUp1?=
 =?utf-8?B?b0hvU0pUTjg4cmloM3FZdVN4bjVjdWhST1lYNHE3TDVkeFBrZk9mSTJyazJM?=
 =?utf-8?B?Q2w4RDEyam9yekJDbWZwVXI0dmxRZHVaWm5QeVpveXdGUWpmb0t5dVhYVHFV?=
 =?utf-8?B?TVp2cFVBaDg3VmlJWTVwdkRabmxBTW10UFBSQTA1bStVMW1rdjhBQXR0RXp6?=
 =?utf-8?B?VzI1Y0U3aDB1U24vV3U3MGtJdGFHNkplYjBMTkJKV1VGbzhta2FyTWgrWEhr?=
 =?utf-8?B?TmhqamZBSXIzOVRTRThLZk5MUlZzdVhmUUQ1b3ZZanVOa28zU2NoT0tPS0o0?=
 =?utf-8?B?cENuM0UyWStjVUNZTENKVTZGQkg0dURVTXQxUVFrTTMwQU5BbjZiS0pqa1FD?=
 =?utf-8?B?ZmdDUFk4bUNSNUJ3WFJUSXZvbmUrWWdLd2tINXZybjhjdjF0Q2RVZWJjNDJH?=
 =?utf-8?B?YzNIK3o1Z0J5QjM1dmd5czVWMWpPMDgvdWtUV1YvelpUU1Q1MUg0NTVEazQv?=
 =?utf-8?B?UUgyZmlpaW9IMjQxTHFWMFRlS0FxdXlYbDVVYm5KQVQ2S1RNazNxdVdZZVNo?=
 =?utf-8?B?ZlB1K2lnNml1cFJPZERUSjdXTVRSNEhkT3RFdFlmclhIMzRKTUk5a0cwNCtS?=
 =?utf-8?B?NkxtS1ZMWUJObzJHZ2xjTVdoZ2dwRVM3c0hudmVYYkpyWXhLd2VnQTJtTzlJ?=
 =?utf-8?B?TGIvaCsxS2NIdW9FWGVUTkVJenFvdy8rZkJiMk1vckJGbHlRNmhockg4aFFm?=
 =?utf-8?B?cHJMdTlQSjVXelExVzZNcHNZenpyY2ZtWUY4OE1xWks2ZnNkYzNnNXJ1Q1N1?=
 =?utf-8?B?VStnUW1GRHZLakNsMDR6OXFES3BISitYbHhzYVhUZEthbVRIekNtRUpGKzIy?=
 =?utf-8?B?WFFEbFlYRCtmV2F4NzdUa29CdmNlYVVYaktudVI1TWRrS3Z5cVpSL1RYb2RH?=
 =?utf-8?B?V0ZXSnpBcytOb3NPZjIvbzJKY3VHU0c5WUlaSzYxcEtMNW1hcEc5bEtwRzZL?=
 =?utf-8?B?UkdVNHkybHBvRE9RNk42TG5mYXJRL2tSQVhGOHljanh5dWtpZVpzcUpxOGNO?=
 =?utf-8?B?YjN4K0pJa3lnUUl4ZFBUREZxTlovNlJiTHIzNXErYU44WGYzc0tVbDY1WkdS?=
 =?utf-8?B?ZVFDZVdabVlOeExuSjRQOWprK2xlbUNVcVNDc0Z6U0hPa2w3V29IY0dtN01W?=
 =?utf-8?B?WWtRVGpNc1gzQldGR0hNRzVrUngyRnQ3ZFN1azR3UE1BaEt4L296bTVTZTh5?=
 =?utf-8?B?NkZVVk5DWXZOUHFRSnlqVGc5MCtpRFJRdmJnZVBNR2RFU3dZVnRIVjFOTyti?=
 =?utf-8?B?ZFRlTzNQTENoZUVVUHBNWitvVExWck9vSXZTK1hYdjA5TStHK1V5YmNKN0Zz?=
 =?utf-8?B?bXFyd0NHbE51bWdPUmxqRFhpK3BiK0dxOWZ4TXAyc09TMDZyMC9HUXp0THRE?=
 =?utf-8?B?SXlrczBwYURheVo0M3I2akRFbEFkdlloUUNNbm81T05BSkVXbDhiUkpjZXJR?=
 =?utf-8?B?aEY3c2dmWHdMSWNqSUUxTHkwYmF2TVBXTW1ENTVNZlNsQ1d0MnBtRTJvdHJP?=
 =?utf-8?B?cWRhSXRFNlVFeDkrZTBIQTdxQlMxb05tSEZ0LzBmb0RqY25nN2pSQU8zc3hU?=
 =?utf-8?B?UndqSzJyRnkwemdjR3Z2QnBlZmZsSHZkWlhpcjZWS05OT0prN051SlkxTXha?=
 =?utf-8?B?WU41VklMYTdUWFdISUltU3FERkQzQlBzaXVyS3F0Mkp3RXpXTkZyakVpVG5Q?=
 =?utf-8?B?QnF5dnUwSE9Uci9FaUIyRHZDUEx2dXJoamZIdGRiZWREdnMybTg3Y2g3THMr?=
 =?utf-8?B?ZmVYN1NDV0RFaDhhcnBpd0hvMUZGSnZjKzl0cVducURpemhjU1ZHWldxVUNM?=
 =?utf-8?B?Sld6VjJzeUtRZW1VU3YvVjY5WUlKTEc2aVp6NmhscWF1bGFVckV1NjJTcUFw?=
 =?utf-8?B?WjVuU1lLVCtXTGF6SmhxK0g0SGNaallMaW5yVEljQW8xZUdGL21uSWNGelRN?=
 =?utf-8?Q?+tDyTI/IJiK7OKtYu5?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da1accad-88f4-4798-0692-08df6550f801
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 02:10:32.5210
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VxT0/rj4wMcp8ooZg8bvKlhx5JjpH6Ozk1BAHffr9V2FSExTesDiNq5Tr+ccDzsvW0uITTAOgrR7aGSKYjVsMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB111844

PiBUaGlzIGlzIGFuIGF1dG9tYXRlZCBtZXNzYWdlLiBUaGlzIHNlcmllcyBsb29rcyBsaWtlIGEg
Zml4LCBidXQgaXRzDQo+IGNvbW1pdCBtZXNzYWdlcyBzZWVtIHRvIGJlIG1pc3Npbmcgc29tZSBp
bmZvcm1hdGlvbjoNCj4gDQo+ICAtIEhvdyB0aGUgaXNzdWUgd2FzIGRpc2NvdmVyZWQsIGUuZy4g
aGl0IGluIHByb2R1Y3Rpb24sIGhpdCBkdXJpbmcNCj4gICAgZGV2ZWxvcG1lbnQsIHN5emJvdCBy
ZXBvcnQsIG1hbnVhbCBjb2RlIGluc3BlY3Rpb24sIExMTSBvciBzdGF0aWMNCj4gICAgYW5hbHlz
aXMgdG9vbCBzY2FuLg0KDQpUaGVzZSBpc3N1ZXMgd2VyZSBmb3VuZCBieSBMTE0gKFNhc2hpa28g
cmV2aWV3KS4NCg0KPiANCj4gIC0gV2hldGhlciB0aGUgaXNzdWUgd2FzIGFjdHVhbGx5IHRyaWdn
ZXJlZCwgb3IgaXMgb25seSB0aGVvcmV0aWNhbA0KPiAgICAoZS5nLiBmb3VuZCBieSBMTE0gYW5k
IG5vdCBwcm92ZW4gYXQgcnVudGltZSkuIElmIGl0IHdhcyB0cmlnZ2VyZWQNCj4gICAgcGxlYXNl
IGluY2x1ZGUgdGhlIHN5bXB0b21zLCBsaWtlIHRoZSBzdGFjayB0cmFjZSBvciBrZXJuZWwgbWVz
c2FnZXMuDQoNCkZvdW5kIGJ5IExMTSBhbmQgbm90IHByb3ZlbiBhdCBydW50aW1lLg0KDQo+IA0K
PiAgLSBXaGF0IGhhcmR3YXJlIHRoZSBjaGFuZ2Ugd2FzIHRlc3RlZCBvbi4gRm9yIGRyaXZlciBm
aXhlcyBwbGVhc2UNCj4gICAgbWVudGlvbiB0aGUgZGV2aWNlIChhbmQgaWYgcmVsZXZhbnQgZmly
bXdhcmUgdmVyc2lvbikgdXNlZCBmb3INCj4gICAgdGVzdGluZywgb3Igc2F5IHRoYXQgdGhlIGNo
YW5nZSB3YXMgbm90IHRlc3RlZCBvbiByZWFsIGhhcmR3YXJlLg0KPiANCg0KVGVzdGVkIHdpdGgg
eGRwLWJlbmNoIHRvb2wgb24gTFMxMDI4QSwgWERQIHBlcmZvcm1hbmNlIHJlbWFpbmVkDQpjb25z
aXN0ZW50IHdpdGggdGhlIHN0YXRlIHByaW9yIHRvIHRoZSBjaGFuZ2VzIGFuZCBzaG93ZWQgZ29v
ZCByZXN1bHRzLg0KDQo=
