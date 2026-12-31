Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798700628;
	b=cfINDa+uCHli3kbZ1oRkWnydSuyqWa+PjjVfHpUykuGALvzf56QAXUY96DdVlfpSLBe5
	 KIZPTlTnXDOGpYCPa9YJX5m8ucIHP3oMtVqNnQirjwGlV8Nx+bcMzjRC4RYaeWdJDZvxj
	 tbRPduOdxkCs3cftAUhwOqXVz7yaXt1LScXQEtQPSFNMT0DteVN5xCBUjdnR6DD4llcBg
	 a2Z3cBxUW7GF50rFbA8DEw2dEQeV1LK0mtpO/kop59aBDVRQJj1F3pE50vtED/PqqNnne
	 CzPtVcxSJSB7YO0okOo34h24/GFfxsTpL5N7P1pZAqHmhK9OldYNwPNwiPOhoiMC1Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700628;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-sharedmailbox-routingagent-processed:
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
	bh=TxCGwtcdywaeb+nEjQVDcJOwGkn8RBtxsokfI5jnSzw=;
	b=EDsgOf4TKFkmtmnmJBuBgC7s/VCAdN9Jh38pq7O22FYo057IByzAuZyN0QQpf51VmVom
	 HHpaTS/MovzXiBC9C7T50DkFsT87vLWUG31//+yo2H/JUcWumFxkQ8X14exbmwj1QzWEc
	 aIRGfve1RzCt4t5sif7wIxxkPj0FWiynCb0FYUixC6yiHCc4DMJgqLP09BrVOp9Z43RCb
	 nv5RW2kJprF60HSHakpyw48NCWI30efthssLO5OySA/wYffDBlsyG1uFXD8fCjfHURmFn
	 /oCPiMouSucBeDzN6+ggd7Vz7McMa06IC4CHYVFoYNkuHBheZWw7gLXgapMYa8Zq0rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ronlAyR1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.0
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010000.outbound.protection.outlook.com [52.101.84.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DB7606A68E;
	Thu, 31 Dec 2026 07:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DB7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ronlAyR1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SnzfhJ2ikDTDGn7ZgzI1r4sajS/ldFKq13eAv0begLAdINXzzSzDV2ZFoGtusTcsXT6DmQDr1mpM6wKFIEGm4NWdRH2UTkMInMZ9nreGbN7bOeg3uvbpYbEBwhzk0yjzvFlc859GpspUItJTa68rVucs3AsE07CU3TwmFLeGnfZ3YeWSJO7sBoJiteTbrnMDLyqhB+b4DFnd2fEnwEHkfx93eapYcl/Uf9A8PXGY76ewrkMYXbNMajZSk3EQT4qtnrJGFT3l9KphWXrxJQB+OQJEM8xF1rT6H+OVB9kDEyLrnTdKBrNs1nTvmjawhT2DqzJ46nMX+iNCwr3qWTYh4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TxCGwtcdywaeb+nEjQVDcJOwGkn8RBtxsokfI5jnSzw=;
 b=Y0EK0W03jWLFT9EYgv0T1omoWy3pGd9kO335yFHQU4fnNUBloYFIiRwgV0kHHONpb8QDiSMxxKkuOeMHPlWb7QK070sJe556een4uMSQeLvY7wu678f5hzQ0ETnsxtpiRF93RgZnjd1xKRstyEhcjg1GewsD9SpQbo4ZunNCXPqvMBQo4V8whuaGpEXiEPSEzH9FiZ8Oo3iN+jTKHB52RjuccQiOqzhEqno3F2yxR8aY2xXp1kIC6c79aF/NWl9P/yOoThzLL3NluZuHBGNdywgpkZsACVt6mkvSwJ1zOf0JuG+4ULkm+RTwge073vOnxR6OXltc1TCjU28Zl2eNNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TxCGwtcdywaeb+nEjQVDcJOwGkn8RBtxsokfI5jnSzw=;
 b=ronlAyR1ZogPNLbnLPchneIm2aCpsIO0H2Ml5KA2SyCL+9UvCaSvymq0UpoBfYQe+MyZLVLvarQT0cLpKsDPAnaDhlCio8v19fm9oGShcgKi77W7FHS9/OCW21QsEZgTDN96H8izsLmjYBlhdOrnQan2UZIIPaQUDaI0e6/G6IdOitxc/N/ZUxI8ZN+xZuV0p6xYUNBKqk0iziSn1SWOsIgkS1N9CR9jLP/VzW3+1LchG9LxNxnGEQQNEk9c2kY1v+s6cIRtK0838xCEgc+nSMgXAIp9wS6KMEcV4bc+Yr/O8oP40ZdjXMIR23ZrYSF0uWHMyRJ7jkhNvm+8l+JHWw==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by GVXPR04MB10382.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 07:03:41 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 07:03:41 +0000
From: "Wei Fang (OSS)" <wei.fang@oss.nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, "Frank.Li@kernel.org" <Frank.Li@kernel.org>, Vladimir
 Oltean <vladimir.oltean@nxp.com>, Networking <netdev@vger.kernel.org>
Subject: RE: [PATCH net 11/11] net: enetc: forget XDP frags released by the
 BPF program
Thread-Topic: [PATCH net 11/11] net: enetc: forget XDP frags released by the
 BPF program
Thread-Index: AQHdlzfHY3YhrhbiZE2bfxpvNogwsLd004AAgAHoMDA=
Date: Thu, 31 Dec 2026 07:03:41 +0000
Message-ID:
 <AS4PR04MB933807C2BCF78D29AB715510882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <20261229020022.2017011-12-wei.fang@oss.nxp.com>
 <sashiko-outbox-292244@kernel.org>
In-Reply-To: <sashiko-outbox-292244@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|GVXPR04MB10382:EE_
x-ms-publictraffictype: Email
client-request-id: 0918af8b-1ff6-462e-a0b1-80753704688a
request-id: 91f69a7f-136f-44fd-d812-08df670c33e1
x-ms-office365-filtering-correlation-id: 91f69a7f-136f-44fd-d812-08df670c33e1
x-ms-exchange-sharedmailbox-routingagent-processed: True
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|23010399003|366016|19092799006|1800799024|4143699003|11063799006|56012099006|6133799003|38070700021|18002099003|22082099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 seMFIT4dx73Hr1Wu6XNytRRW5sdBics1A66WHYsSv0DqhmxCCEHVB7K4RfvK1mymcMd4eHlx9thN1hwDMIaXkmZeH7fwRxXobr5xVxulxlTJ63G+FLUsKzZUl/BAXcspX+Lik0/SqiYSR3xM6TG++GUDbz5tnJo+SE0/fBrbkKerdU1iXk4zcDuYWbX4drwfyctLz/ADf+JLMnEAowZtnkq5OFtmFu+/xCoUqRreONRgd0IvrvXP6uj7Ry+jY4TIgCMpAGp5LZEP27NaU5JvOMNseLiNxNGfz4twdN4DUvWknKvpUJl8sG5gf5egnB9qDGn0+wNjbVjTEpK4vGoB5zg0PtenRh2o9kI92v/0RIpHwWBN3IWfDFriaqkZXSaeeGg1Tc3pvXMnUpZZV3X7k0tJjkukYnpCajD7hIcnt8S5YVnLbBKPsOB2PpX21v097zU+GN7FDIdOm+DosTWd5IM8vEO/dDvQzmPnVuk5E/BynrtbWWNl/tV/n+wIRatpKQEq4stWXOPHHkj407KEUH76/tyKmx6XsPXaNWnI9iIkPehmePejOI7AG0Crk6J4IgG1VuKu9upgf+17NrmQqq39bWSsA672k8RCOCHZ6igwpkUkwiYwDugSkicYFJcBgZZRc6TR/TyDMMzRtHbAeoDwOpPT7/DZAD3Ocei7y7WXEGR92KttUwuvyOsfZ9w7OApVK4ur/b7Qk5UpU08pnU3cOBXFEKasZoqViFNMquM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(19092799006)(1800799024)(4143699003)(11063799006)(56012099006)(6133799003)(38070700021)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dWo4QVZkeWdoaEVvM3liVXJVbHQwRnZPa2pNbjF2WHJnbzJId1QzUDdJekMv?=
 =?utf-8?B?aURBd0xXdkdhaUF0VmJqK05Dd3p4cHl0eUZDZW1aaWVPcGtSZTF4QnpTbU5V?=
 =?utf-8?B?R1NHOFVyWjFTeXR0QW5aZEtFTHhSV0dQN1JDMHplZldGbVMxbWdGenU0OHNq?=
 =?utf-8?B?NGJKRCtWNW1wdTlrdHZ1cXE3N1dtT1FNb20rTlBoMEZpWUttSml0QmZ0UHlv?=
 =?utf-8?B?RVU2ZTVPaGtqN2UxQ2JGVGlHZ0t4UTlCNUtOckNybENNYzVlMDNkVDhEV3JU?=
 =?utf-8?B?aG14UjFORHdIUy9pMEZWTTFtelhEV1VudkVPOHpoZnd6dU1wTCtUSDZoU25z?=
 =?utf-8?B?TGJqVyt0YUppS3VJM2xQUU1rZkZTS2JKcHlIQkU3Z3hRWWlreHRlZTgwcGE3?=
 =?utf-8?B?cG1idXRkRyttRXBTZ0tseVcvekZBcG9BR2FUeS91S1ZFdG5tek5PS1pYbUgv?=
 =?utf-8?B?NVpsTDVZcVdhS2FoQWd2RHVvVG82T2hrMDdUdmQxVHhtMDE0SFB3Q1NDd0w3?=
 =?utf-8?B?VTZJL0ZXcnd6eFRNRnRWSU9nM1FGRDdQMitEMWcrZUp1VWkzQzJZT1J5UEFK?=
 =?utf-8?B?MVl5cWhiTVVBOWRlWnRJTzlHY1NGaFpUdHVpeWtVbGdwNHZaN0ZhdUJpckRO?=
 =?utf-8?B?dElWNXN6TU1aY1U1TnhGQ0ZGLzNiaDR1aTgwMFZLcnlzeFpwQmxMUGZTK3Zu?=
 =?utf-8?B?QjdTei9UZytrYTFHeUJ1bkEwa01valhFWmVEb3RCemlHSmE3OWlNS09BazFD?=
 =?utf-8?B?WU84Qy8yVWJBOUJvMldNd2tVcHhWVHU1QjZVb09LV2pBYTdUNnZiTmxPajhw?=
 =?utf-8?B?Y05SR3RiWGRHdjBWQ0xqRlk0TWxYVTkwem1YeUpRYnUrUHJrTC91SjBYR0xH?=
 =?utf-8?B?QWpDYmRTY0tBQ2FLQzMrYmdIYnJmZE10aEd3OGFBejJROGo4NGxxWU9xWFFK?=
 =?utf-8?B?VTJrTzN6bm5vdVBJK0VmUE5VN09vSXhOS0toTWhaTHRMM3k3M0VMN2w2cFg3?=
 =?utf-8?B?L2FZWEx3UWhkcHpqaXRlV21XbnFIYXhtUjg3OWJ3TU5nSEtJaEJBOUtSQ29I?=
 =?utf-8?B?bkFqSmMyaS9yVEFmbjY3bTFPRHdGcThJTHZaQW9Xd0F4NC8zVHF1RnBxcUF3?=
 =?utf-8?B?LzA0VUhUWTZuRmkrLy85V2N5N3RPNmpweWdvbGVqMDRlZTEweHpNUzhybXhL?=
 =?utf-8?B?Z1pmY2c1cm8rdUlaTlNtOUplanJPMDdmUHZINm1iTnphZVVqczl4Q3FwNjhQ?=
 =?utf-8?B?WWhITmZKOTFTYjJOWWMxKzJmUlhEdk9zU1FhckVaejVyMC9DdWk2UHIxd2VC?=
 =?utf-8?B?dThQMjZCbzB1MEJ6eDF6eGxjZU9nOVNRV1pEQU5Ib25GaVk1QnRhZ3NlbStO?=
 =?utf-8?B?WnZyZ3RHMkdRSUdQS3M4S2JrSzF3L1cxYzJwbi9LWEVJVC91Rkk0ZWR6RjVC?=
 =?utf-8?B?UXJ3V1cyYkk0eTdoUmxjWnE1V2tPZTJma0l2NW1vUXJJSzBtQkN5TzRUY29L?=
 =?utf-8?B?eWdHR2FBN05DbXU2bWRZV3dEMVZqTVJzSXBKUkFkbm5SeXFtS3Vha3d2dFh0?=
 =?utf-8?B?Ny9EOXY5dnd2dHdyRGJYdzZaMW10VGFyVlAySnhXWHpWOXBsM3grWVVtaVdk?=
 =?utf-8?B?V3BqYldOQkowUmxEM2pwTzBGTjJJTkQ4WjNmV0hxL2RndW9Vc3dVY0hoUVhT?=
 =?utf-8?B?bDl5cjN6UU1PL011R3VGYmhGWnFnUXcwLzMyN3RrZXFQTUd5dUR4eHJ4KzBY?=
 =?utf-8?B?Q3ZmVVlxUm5zanB4akN1K2grK0JYWUp5WGtjdXkyNVpZaDFsTk9CRm1pUkpU?=
 =?utf-8?B?aTNoOWNsQ1RnL3NSQmgxcWVJT1hZTHZ4am8rRWpKT0RjaEg0VnFLT0psWWs5?=
 =?utf-8?B?WjZPaFVQNis0Yk93ZDlrbnR5YnB5VGt3eVI1WEZHdGZGYlBULzBRR0FVS2dv?=
 =?utf-8?B?a0dzNDJKQ3BUVDhSY0JIZDAzUVZheGR3MjkvV1paakNmTFNvL0lKUEFidjli?=
 =?utf-8?B?MnZhZ3dxb05NaVpnTVpwZkFNR0ZJY3Z6R1lvMkQrOG4yZmkwdWlVQzlTdEFY?=
 =?utf-8?B?TTkzSXl2dHE5ZndUR2VPVkQ0NitaSHcyaUFVT3hGSnJkUXVJOUhLLzYrNDdE?=
 =?utf-8?B?MGwrckVVT2ZLOCsxV1M3YU5pUVhRdkxiYnFRaGh5VWM4RENqZWpqbC9JcDho?=
 =?utf-8?B?MjBCZENaNENDMWZ5MHBxMGwwc0FUV3AzR1VkR09JVnhpTzBjd094clcySmN1?=
 =?utf-8?B?c0x4Nm5acVE2bE5FMkxmY0l4RWROblJEMHI0RXhmY01DLzdRYURVSU1FMkVn?=
 =?utf-8?Q?lI/km9+JAtXAaKwLMG?=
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
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91f69a7f-136f-44fd-d812-08df670c33e1
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 07:03:41.6446
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uyo6Lu62Xljznn2kIjZU6T1kPcwd5ZM+mQ4RB3pqBbgCjkBK9RzjkVVyDhMqK1YBLnxLQhKrl06iO3qYDDal1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10382

PiA+ICtzdGF0aWMgdm9pZCBlbmV0Y194ZHBfcHV0X2ZyYWdzKHN0cnVjdCBlbmV0Y19iZHIgKnJ4
X3JpbmcsDQo+ID4gKwkJCQlzdHJ1Y3QgeGRwX2J1ZmYgKnhkcF9idWZmLCBpbnQgcnhfcmluZ19m
aXJzdCwNCj4gPiArCQkJCWludCByeF9yaW5nX2xhc3QpDQo+ID4gK3sNCj4gPiArCXN0cnVjdCBz
a2Jfc2hhcmVkX2luZm8gKnNoaW5mbyA9DQo+IHhkcF9nZXRfc2hhcmVkX2luZm9fZnJvbV9idWZm
KHhkcF9idWZmKTsNCj4gPiArCWludCBmID0gMCwgbnJfZnJhZ3MgPSBlbmV0Y194ZHBfYnVmZl9u
cl9mcmFncyh4ZHBfYnVmZik7DQo+ID4gKw0KPiA+ICsJLyogU2tpcCB0aGUgaGVhZCBidWZmZXIg
Ki8NCj4gPiArCWVuZXRjX2Jkcl9pZHhfaW5jKHJ4X3JpbmcsICZyeF9yaW5nX2ZpcnN0KTsNCj4g
PiArDQo+ID4gKwl3aGlsZSAocnhfcmluZ19maXJzdCAhPSByeF9yaW5nX2xhc3QpIHsNCj4gPiAr
CQlzdHJ1Y3QgZW5ldGNfcnhfc3diZCAqcnhfc3diZCA9ICZyeF9yaW5nLQ0KPiA+cnhfc3diZFty
eF9yaW5nX2ZpcnN0XTsNCj4gPiArDQo+ID4gKwkJaWYgKGYgPCBucl9mcmFncyAmJg0KPiA+ICsJ
CSAgICBza2JfZnJhZ19wYWdlKCZzaGluZm8tPmZyYWdzW2ZdKSA9PSByeF9zd2JkLT5wYWdlKSB7
DQo+ID4gKwkJCXBhZ2VfcmVmX2RlYyhyeF9zd2JkLT5wYWdlKTsNCj4gPiArCQkJZisrOw0KPiA+
ICsJCX0gZWxzZSB7DQo+ID4gKwkJCS8qIFRoZSBvdGhlciBoYWxmIG9mIHRoZSBwYWdlIG1heSBi
ZSBvd25lZCBieSB0aGUNCj4gc3RhY2sgKi8NCj4gPiArCQkJZG1hX3VubWFwX3BhZ2VfYXR0cnMo
cnhfcmluZy0+ZGV2LCByeF9zd2JkLQ0KPiA+ZG1hLA0KPiA+ICsJCQkJCSAgICAgUEFHRV9TSVpF
LCByeF9zd2JkLT5kaXIsDQo+ID4gKwkJCQkJICAgICBETUFfQVRUUl9TS0lQX0NQVV9TWU5DKTsN
Cj4gPiArCQkJcHV0X3BhZ2Uocnhfc3diZC0+cGFnZSk7DQo+ID4gKwkJCXJ4X3N3YmQtPnBhZ2Ug
PSBOVUxMOw0KPiA+ICsJCX0NCj4gPiArDQo+ID4gKwkJZW5ldGNfYmRyX2lkeF9pbmMocnhfcmlu
ZywgJnJ4X3JpbmdfZmlyc3QpOw0KPiA+ICsJfQ0KPiA+ICt9DQo+IA0KPiBbU2V2ZXJpdHk6IExv
d10NCj4gQ2FuIGVuZXRjX3hkcF9wdXRfZnJhZ3MoKSByZXVzZSB0aGUgcGFnZSBpbnN0ZWFkIG9m
IHVuY29uZGl0aW9uYWxseQ0KPiB1bm1hcHBpbmcgYW5kIGZyZWVpbmcgaXQgd2hlbiBlbmV0Y19w
YWdlX3JldXNhYmxlKHJ4X3N3YmQtPnBhZ2UpIGlzIHRydWU/DQo+IA0KPiBXaGVuIHRoZSBvdGhl
ciBoYWxmIG9mIHRoZSBwYWdlIGlzIG5vdCBoZWxkIGJ5IHRoZSBzdGFjaywgX194ZHBfcmV0dXJu
KCkNCj4gb25seSBkcm9wcyB0aGUgdGVtcG9yYXJ5IHJlZmVyZW5jZSBmcm9tIGVuZXRjX3hkcF9n
ZXRfZnJhZ3MoKSwgbGVhdmluZw0KPiBwYWdlX3JlZl9jb3VudChyeF9zd2JkLT5wYWdlKSA9PSAx
IHdpdGggdGhlIHBhZ2Ugc3RpbGwgRE1BLW1hcHBlZC4NCj4gDQo+IENsZWFyaW5nIHJ4X3N3YmQt
PnBhZ2UgZm9yY2VzIGVuZXRjX3JlZmlsbF9yeF9yaW5nKCkgdG8gYWxsb2NhdGUgYW5kDQo+IERN
QS1tYXAgYSBmcmVzaCBwYWdlIHZpYSBlbmV0Y19uZXdfcGFnZSgpIGZvciBldmVyeSByZWxlYXNl
ZCBmcmFnbWVudC4NCj4gUmVjeWNsaW5nIHJldXNhYmxlIHBhZ2VzIHZpYSBlbmV0Y19wdXRfcnhf
YnVmZigpIHdvdWxkIGtlZXAgdGhlbSBvbiB0aGUNCj4gcmV1c2UgcGF0aC4NCg0KUmV1c2luZyB0
aGUgcGFnZSBjb3VsZCBhdm9pZCBhIERNQSB1bm1hcCBhbmQgcmVtYXAuIEhvd2V2ZXIsIGNhbGxp
bmcNCmVuZXRjX3B1dF9yeF9idWZmKCkgaGVyZSB3b3VsZCBhZHZhbmNlIG5leHRfdG9fYWxsb2Mg
YmVmb3JlIHRoZSBYRFANCnZlcmRpY3QgaGFuZGxlciBoYXMgZmluaXNoZWQgcHJvY2Vzc2luZyB0
aGUgY3VycmVudCBmcmFtZeKAmXMgUlggZGVzY3JpcHRvcnMuDQpUaGF0IGNhbiBjYXVzZSBhIGxh
dGVyIHJlY3ljbGUgb3BlcmF0aW9uIHRvIHVzZSB0aGUgc2FtZSBzbG90IGFzIGJvdGggc291cmNl
DQphbmQgZGVzdGluYXRpb24sIHRoZW4gY2xlYXIgaXQuIEnigJltIGtlZXBpbmcgdGhlIGN1cnJl
bnQgdW5tYXAtYW5kLXJlbGVhc2UNCmJlaGF2aW9yIHNvIHRoaXMgcGF0Y2ggZml4ZXMgdGhlIHBh
Z2UgbGlmZXRpbWUgaXNzdWUgd2l0aG91dCBjaGFuZ2luZyB0aGUgUlgNCnJpbmfigJlzIHJlY3lj
bGluZyBvcmRlci4NCg0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiBAQCAtMjEzMSw4ICsyMjE1LDE1
IEBAIHN0YXRpYyBpbnQgZW5ldGNfY2xlYW5fcnhfcmluZ194ZHAoc3RydWN0DQo+IGVuZXRjX2Jk
ciAqcnhfcmluZywNCj4gPiAgCQkJcnhfYnl0ZV9jbnQgKz0gVkxBTl9ITEVOOw0KPiA+ICAJCXJ4
X2J5dGVfY250ICs9IHhkcF9nZXRfYnVmZl9sZW4oJnhkcF9idWZmKTsNCj4gPg0KPiA+ICsJCW5y
X2ZyYWdzID0gZW5ldGNfeGRwX2J1ZmZfbnJfZnJhZ3MoJnhkcF9idWZmKTsNCj4gPiArCQlpZiAo
dW5saWtlbHkobnJfZnJhZ3MpKQ0KPiA+ICsJCQllbmV0Y194ZHBfZ2V0X2ZyYWdzKHJ4X3Jpbmcs
IG9yaWdfaSwgaSk7DQo+ID4gKw0KPiA+ICAJCXhkcF9hY3QgPSBicGZfcHJvZ19ydW5feGRwKHBy
b2csICZ4ZHBfYnVmZik7DQo+ID4NCj4gPiArCQlpZiAodW5saWtlbHkobnJfZnJhZ3MpKQ0KPiA+
ICsJCQllbmV0Y194ZHBfcHV0X2ZyYWdzKHJ4X3JpbmcsICZ4ZHBfYnVmZiwgb3JpZ19pLCBpKTsN
Cj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBEb2VzIHRha2luZyBhbmQgZHJvcHBpbmcgYSB0
ZW1wb3JhcnkgcGFnZSByZWZlcmVuY2UgcGVyIGZyYWdtZW50IGluDQo+IGVuZXRjX3hkcF9nZXRf
ZnJhZ3MoKSBhbmQgZW5ldGNfeGRwX3B1dF9mcmFncygpIGludHJvZHVjZSBhIGhvdC1wYXRoDQo+
IHBlcmZvcm1hbmNlIHJlZ3Jlc3Npb24gZm9yIHN0YW5kYXJkIDE1MDAtYnl0ZSBNVFUgZnJhbWVz
Pw0KPiANCj4gT24gNCBLQi1wYWdlIGtlcm5lbHMsIEVORVRDX1JYQl9ETUFfU0laRV9YRFAgaXMg
YXQgbW9zdCAxNDcyIGJ5dGVzLCBzbw0KPiBldmVyeSBmdWxsLXNpemUgMTUwMC1ieXRlIEV0aGVy
bmV0IGZyYW1lIGlzIG11bHRpLWJ1ZmZlciBhbmQgaGl0cyBib3RoDQo+IHBhZ2VfcmVmX2luYygp
IGFuZCBwYWdlX3JlZl9kZWMoKSBldmVuIHdoZW4gdGhlIEJQRiBwcm9ncmFtIG5ldmVyIHJlbGVh
c2VzDQo+IGZyYWdtZW50cy4NCj4gDQo+IFRoaXMgdHVybnMgWERQX0RST1AgYW5kIFhEUF9UWCBm
cm9tIHplcm8tYXRvbWljLW9wIHBhdGhzIGludG8gcGVyLXBhY2tldA0KPiBhdG9taWMgcmVmY291
bnQgUk1XIHBhdGhzIGFuZCBpbmNyZWFzZXMgc3RydWN0IHBhZ2UgY2FjaGVsaW5lIGJvdW5jaW5n
IG9uDQo+IGhhbGYtcGFnZSBmbGlwcGVkIGZyYW1lcy4gIEFtb3J0aXppbmcgcGFnZSByZWZjb3Vu
dCB1cGRhdGVzIHdpdGggYSBidWxrDQo+IGJpYXMgKGFzIGk0MGUgZG9lcykgb3IgbW92aW5nIHRv
IHBhZ2VfcG9vbCB3b3VsZCBhdm9pZCBwZXItcGFja2V0IGF0b21pY3MuDQoNClllcywgb24gNCBL
aUItcGFnZSBhcm02NCBjb25maWd1cmF0aW9ucyB3aXRoIDE0NzItYnl0ZSBYRFAgUlggYnVmZmVy
cywgZnVsbC1zaXplDQpmcmFtZXMgYXQgYSAxNTAwLWJ5dGUgTVRVIHVzZSB0d28gYnVmZmVycy4g
VGhpcyBhZGRzIHR3byBhdG9taWMgcmVmY291bnQNCnVwZGF0ZXMgcGVyIHBhY2tldCB3aGVuIHRo
ZSBmcmFnbWVudCBpcyByZXRhaW5lZC4NCg0KSeKAmW0ga2VlcGluZyB0aGlzIHBhdGNoIGZvY3Vz
ZWQgb24gdGhlIHBhZ2UgbGlmZXRpbWUgZml4LiBXZeKAmXJlIGNvbnNpZGVyaW5nIGENCnBhZ2Vf
cG9vbCBjb252ZXJzaW9uLCBidXQgaWYgd2UgcHVyc3VlIGl0LCBpdCB3aWxsIGJlIGRvbmUgaW4g
YSBzZXBhcmF0ZSBzZXJpZXMuDQoNCg==
