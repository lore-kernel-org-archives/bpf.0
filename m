Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619411;
	b=iA5lBbJ915833hc9qswaAvJv2A9yNgTIgMUAFq1DyG6ycjFByqyS2gTspTjoSiHFCMbl
	 T7UnzuKoIX2ocow+VRSOsFvKqGaheroRhx7tb547KqAkMvvI6m1RO43NCMXDbC26oe8Po
	 bpLx2Gag4B1uFxk/4kDe7xKl7wO6e7F7xa66JouDgqBHeqMCGdAP9H/vnvm4gQoRNtj4p
	 anNBX7dgS1lQqTQKG1xnsdZlpJlmM8pcMKRFqww4oh+XHTULNZw9l48h31GVOLfuLSHUw
	 GazQ6oA9mRHGnTyLUwJ8rj2cUsPuQ2kiiFjoqfzoR0QLcade7B9i9XUa+X7diOQfO9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619411;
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
	bh=lbaS4b4vWMNAGBIDwswoL89m2j77QGJfNXIeApLSnBk=;
	b=Tyvq9qJcCQuw6X512EMvysk4vT8e4xOTWMg3POsiwbzoNCbqLOoUGi4fp3M5/CcGZeAf
	 BfPng3CVRDiCFOusos0DSxtlJVVZvmdCTtXAbU3m9uCL6LUwB/1k8zm8r84hGO70zlUMm
	 QWmM7pBXKX+x5UoksU/vQL+YBInO7p61pRpC9qPqOY5JLHYBy4P7P2IZVxRqpmiCZFBeS
	 OgVFegvDipttz4iOb2zjoOnMGT+iTFzO7piYHFV+FN/3USiHHzR4+0bDqJhXOHpZD7ue1
	 +pF3tKKqslF3Q4dIv6/Ui6XMC8ZwV/jkiVG5Z4BGLk3mpZVvo2+s34cseDCxct+9SGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZtTyXBTm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013063.outbound.protection.outlook.com [40.107.162.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A22606A682;
	Wed, 30 Dec 2026 08:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A22606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZtTyXBTm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TvdDsF5ZwYuKHqKvug1nkmdqFyb/gbJfq07jkyLBOfNVvCxIEbRaRWpdtcLXToDwV6KvCYBF4KYKKqaS4vFldoBU3YMPmFy+SDTI0UDdw0PJd2mhx5wUCsswbDWfpkirKSBh/TynJcVhDbrz8bFnLnt6ZQxLJiALbRJu1ehmlGuuenewPH+tdn1GGmnHH0ZSWDsfKko7LTy9EZqwm2LhiM74dHhGzKApsFkSObHh2ujlPyBYCT2J0HaN95c/+Wg9N3VVlLySYKFZjgNSRbHZorBpqPqFJfG+8FmrK2sLH9wgMArcLAL8edQuX6irYctp4KPcURBmiRolhMXGcQXxTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lbaS4b4vWMNAGBIDwswoL89m2j77QGJfNXIeApLSnBk=;
 b=j1ylCIgOjxZb8pezIqHmAvJCxuhBANUqcc5PDzP+0rhxUzh7x6TQBLpnkkMkkljQ4QlX9xJtLpGXcMHqoTco0b8uuBRmlEzFXWcZ9m1kLZwFNllH5FWgwTD6IkKhiLzs2bl1l96CC72Fqp3RvWGpMDbNhWCzidSqbRgm5ptCB3pqB12OW/bpPosUzPnOMJ/70oP9W5x9R0H9H40f4T4biHFgfF3meVAvQAm2OgOf9wa9KExxROj5lFFKsAoHkKODtSvEypd6dF6nlYJ9sZB/cmQ1E5BhtRxqQQx3WdZ9m0w7Cit43ITS36OqO55dun4c9NHBDHu6KlnXLi8uX1pc+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lbaS4b4vWMNAGBIDwswoL89m2j77QGJfNXIeApLSnBk=;
 b=ZtTyXBTmvXiCgIZ6/wNWGxSgSnI2k1AjCj4ExAZ4oM2rlCkueJa1FiR5biHGjmsXSFwKKuLmHYisGZnlBtVQ7HwlhKcASD9xiuIY8o9dmF1EUnwkK19577+kNEejymTwjytde7Xjqwurqg4/PEr8KtGhZfg42IUXz8UHdV+44/aNgOnhP0BxjdrPYe8GvbxoIqTjxO1neMpfTyK5hpH03BDVt603jSvKAJ6439dbgne8V6Hkx9RBtxmsfAOB0ZoFa+UlRpWwDjwbcP4B3ooEWre87khrvRobohPX2O8x/IWeaqMd/ezpF9tqI+Z0nWxGYpfdWqCZUZ2d+PEBgEmp6g==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by MIYPR04MB12573.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 08:30:05 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 08:30:05 +0000
From: "Wei Fang (OSS)" <wei.fang@oss.nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, "Frank.Li@kernel.org" <Frank.Li@kernel.org>, Vladimir
 Oltean <vladimir.oltean@nxp.com>, Networking <netdev@vger.kernel.org>
Subject: RE: [PATCH net 06/11] net: enetc: ensure enetc_xdp_xmit() calls
 enetc_update_tx_ring_tail()
Thread-Topic: [PATCH net 06/11] net: enetc: ensure enetc_xdp_xmit() calls
 enetc_update_tx_ring_tail()
Thread-Index: AQHdlze1USGH7wwYRUaanRUNu2kmcLd0034AgABuApA=
Date: Wed, 30 Dec 2026 08:30:05 +0000
Message-ID:
 <AS4PR04MB9338C596F70D98DC601834FF8820A@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <20261229020022.2017011-7-wei.fang@oss.nxp.com>
 <sashiko-outbox-292239@kernel.org>
In-Reply-To: <sashiko-outbox-292239@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|MIYPR04MB12573:EE_
x-ms-publictraffictype: Email
client-request-id: d7b60035-4cdc-4025-add2-61133f77a934
request-id: 90e5ecf5-d7a1-4038-a717-08df664f1b6c
x-ms-office365-filtering-correlation-id: 90e5ecf5-d7a1-4038-a717-08df664f1b6c
x-ms-exchange-sharedmailbox-routingagent-processed: True
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info:
 Kfv3D9RFtW/j8zWVDozNkEcsB81sXhw0WqOBsskkhsU7ymwzn1FF9XzODT/1+Eb34gg23ru9jnYwbAEyqxvtiTi2had+YH6/pggmkJcx1E7xDxuO5C9+cbR3/h6JOFNI2NHmb/yfMuCKca20MPHvO3/GC8s3t7JCy+T8kRmqQaq9yZSEJUBOzFs7dLn+s1yqiA5RCxVAlZuiUIPoBp2iu9hR8Hr8fYIGPpZgJWgXAV7h/evULJTkgcSL4XLdflVcFdBYRRbzCq7OHHGRPNQZHp9nuLRLvL3LNbxLPVawDIY8kUdsPHIVgkHXmsIyIgJkzoudWu+72AzwkPRGPzao3L6LDqJHdWgmZ7H94q8XE3q05NdteY9wEbuZrqkB2TFtSm7R8CV6xubApPFvXJVg8FBDINi7N/AX8VQ88KsepiK1XiSltOKWQRuqfgnOxtI7DhwV6q6gv0+AdI/mMngdsVHrkn4m/yTQOjX+bylXXHvkSXOtgoE5Q7luo7WB6ltPhHkyiueORW5MfRAyjLoUSArbqAS0uO73/6ghoCZgcoDz5KtEhWDUfqgV123qD+n+2Bn/g4ZP5wbUYIJrkV1YtqOFr+9vk8OvyxK+xJ9oiFlnAZWTqG54jG74naOsYQg8UBxsp1xN3EVl19+Zmyr9/g507upNdjBV65Z025cSQ18vul/r2Rfjci7xlTsxoHFeKvSkOo9C00ueCdLc1d4DIeLAJWhu7FfvQdMNGvonQs0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aEtLUUVLRDJSNk12THNZeG9zaUJYVEhZUkhDdUZYd2JuV1FPb0Jna0gySTZo?=
 =?utf-8?B?MHhoNDlRTHNMQjJPMjh0MEd0eEZDZlJOejJqVzE0alpMd1puRWQzZ2F3Vm9F?=
 =?utf-8?B?MXZlWmoxTlVpNlpRUVhNVGM2R2hjU2RGTWdUaTJULy9rcDlrMnhVS2tYeU81?=
 =?utf-8?B?UHBpZnNtdWl5bHgwL3FHMG5ZSEpRd01rZ1JneXVZWTNiLy9lL2V6dGVENFM5?=
 =?utf-8?B?MDVBcjNhUEhjdUlsTm5WekpoamRkMnc4T05QSFZaa2E2ZEhtT3pKK080TFg3?=
 =?utf-8?B?cURlUDNhY2pNd0tTM2p3UHN5MWlUQkU1SHN3N3Q2MVhRNDZIWHBvemo4WGdv?=
 =?utf-8?B?empYQ3dvcm5JbGxybVpVVURIbHpmSGRPak9Ud241aFZXT1BrVTNVQXltWTNF?=
 =?utf-8?B?bFE1SnhyRm5BV0VzaUg1SGN4OElOeTZFb0t1OW9TYzYyMm9ibUxYMzY1eGNt?=
 =?utf-8?B?V3FPYmtiV3BlYjUvMXJ0K05UNlg3emVla1dVTmcyaDVOWWpoMFh0eHowdG5V?=
 =?utf-8?B?bEtNM1ZMcTRxWC92MXV4d0VYMEFER1FqdENzVE9iSmlUS0pieEdseGFHdkx1?=
 =?utf-8?B?ZVpyNElmNGtxaVlJc2ZBdnkzaTRkUUxlMVg2bEVVd2plOUdxSFBNZmg5ajhx?=
 =?utf-8?B?Y3ZPUU5hc05nN1BoRlN0ZU5uNXpXT3ZOYytsa1J4RVpWcDlPcGxDcGM1WUt5?=
 =?utf-8?B?RW5aRXRFRnp0UVFVWnY3NGRlWjBSZFJLc1ZQRGlySEIzWDdRc2l4VnBzK2cy?=
 =?utf-8?B?ODcwdkNtckM0ZTZHNmRwSDgxVWpRZW5zT0JYaXY2VHVGY3hNZ1kxbnNuaHhK?=
 =?utf-8?B?WS9DbkpSd3puZDhLd3VHSmo3UmU0TGtaS0NYZFQwQnVRQ2JNYWk3b3BVWDF4?=
 =?utf-8?B?Zi9Ud3Evc09Bc0ZQMWJyMWczS0t3ZjZUQ2ZZd2hYTHlSdEF0K05CUTFHV2pW?=
 =?utf-8?B?U1VyU2xaakMwS3FUWjV3NERndStCRzh5Ykd4VWQ3YldlbmoyNjNiQXQ2K0xp?=
 =?utf-8?B?S0NDemFNSkFmMk8rRWVFbVRZU0xLVEptKzZRNEZKTUVDVkxCSGdKMFltajhQ?=
 =?utf-8?B?STZ5eDNOcG9lMitGRWN5ckhaYXVRNWN0cGU0YWdOUTEyWTh1TUF1eUFydVFJ?=
 =?utf-8?B?MXF3YmROVno3TG1kNmFwWFIyVEQzcXJJM1FVMGQzYk50VlZQREFKV1VlVmVE?=
 =?utf-8?B?OE9wNGNidEhRd0FpMkxjWXRxQ1hpZkorRGF5Y0VMYVl3T21hcFFKMHQvUVZT?=
 =?utf-8?B?T2cyWk1oaHhSbSt2VW1zaDhtUnp0bDVLcTgyUno2TGpKeWNOMjV4Y0FxeW9L?=
 =?utf-8?B?K2NZQ2VoRFNDZVJNdGdXY2ZoMTR5Z2ZBKzUwZW92M3NKU2xsZ0F0KzJQT2JX?=
 =?utf-8?B?SUVNK1hNN2NmNFRtQnNMeGI4bUJFcHZ3bDd6OXZlNUpFdG41L2NMcnRDYlRD?=
 =?utf-8?B?dTExM3c5a21Tb3ZVRitDNktwbkpuaEZEUUVzVlFQTXRsZWRXb2VtQXNlaXQ1?=
 =?utf-8?B?eHVRaEpKcWV6R2VtaWtnd3ZxNzJCT1pHRmcrZ2pSaWdnQ2dRMkpMaUdXVCtV?=
 =?utf-8?B?bWRNOVdCN2YvWnJCWW5CcTdyQitFcFlZTEhDbyt1VEliVzdUQjZqeFI2YTdj?=
 =?utf-8?B?UnNWUGZTQmREN2VoRnZzeWtjKzAxNnhNZ1ZxbUxLaFJRQzNPczVUQXRETEk1?=
 =?utf-8?B?Q0VCT1hTdUZ0ZXdYVlR5MkNPcmRSWG9HTjVRVHVYcmJVaDVjUG4wRUxZSnBW?=
 =?utf-8?B?Wlk3czJnN09HVmJaZVAwZUJKNE4yQlA3T3laSFJac1hJOFJzUGxBQ3BrQjRN?=
 =?utf-8?B?cVJlVkdCM3pmSmJnU1dZdHBscVVEMHpmRmJtamRuRjQ2M0FiZzdsRzY0WlBL?=
 =?utf-8?B?bmJoZ05KcWxieHdua1RicHNGejQvWlpSK0dzMjRHakVodjcrTHJUN0g1d3Yw?=
 =?utf-8?B?MUxhejJtdWtsU0tsNk5TRzREZG9KY0UwMmlaZnlTMmlxbmZHZnErTS9nVlJP?=
 =?utf-8?B?eElkdE5jR1kzV21BU3dpY0lSR3FYTUZ6SGppZFpNekJGa1JGT0FnSUVMNzlv?=
 =?utf-8?B?ODlOYWpjRjlVU3gvWllOUmt2KzNJQ3EzYmlTenVycHZXQnNNNTA3VGd0akVF?=
 =?utf-8?B?N3Q1L20yQWN6VnF0QTlzbk9LbFJJMFVRWHVVaU9NSXdwOEdxK3AyTDFpODRG?=
 =?utf-8?B?QnRJaGs1N2NEbmxVUXkwYUEvVFk5VG8rUDQzeXl2Z1V1N2F5dkVkOHRBZm1E?=
 =?utf-8?B?NWQvOUYrVEhoZE43UVlGVGU1T3VmbG1FVHB5RjIxTWU1SDVGQVRaY0J5RDdR?=
 =?utf-8?Q?M08klmfiTcw6CdggBp?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 90e5ecf5-d7a1-4038-a717-08df664f1b6c
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 08:30:05.8374
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: q/zFO5hFWYfjSjYang0BvUtTfP6Ytuz+JjnZAkHA9i3NhkhCv0g3BysaF1B5YTnUNNPkhZl5s7DIDWusNtEg0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIYPR04MB12573

PiA+IEBAIC0xOTEwLDIyICsxOTEwLDIwIEBAIGludCBlbmV0Y194ZHBfeG1pdChzdHJ1Y3QgbmV0
X2RldmljZSAqbmRldiwNCj4gaW50IG51bV9mcmFtZXMsDQo+ID4gIAkJCQkJCSAgICAmeGRwX3Jl
ZGlyZWN0X2FycltpXSk7DQo+ID4gIAkJCWJyZWFrOw0KPiA+ICAJCX0NCj4gPiAtDQo+ID4gLQkJ
eGRwX3R4X2ZybV9jbnQrKzsNCj4gPiAgCX0NCj4gPg0KPiA+IC0JaWYgKHVubGlrZWx5KChmbGFn
cyAmIFhEUF9YTUlUX0ZMVVNIKSB8fCBrICE9IHhkcF90eF9mcm1fY250KSkNCj4gPiArCWlmICh1
bmxpa2VseSgoZmxhZ3MgJiBYRFBfWE1JVF9GTFVTSCkgfHwgKGsgJiYgayA8IG51bV9mcmFtZXMp
KSkNCj4gPiAgCQllbmV0Y191cGRhdGVfdHhfcmluZ190YWlsKHR4X3JpbmcpOw0KPiANCj4gW1Nl
dmVyaXR5OiBNZWRpdW1dDQo+IFNob3VsZCB0aGUgayAmJiBndWFyZCBiZSBkcm9wcGVkIHNvIGVu
ZXRjX3VwZGF0ZV90eF9yaW5nX3RhaWwoKSBzdGlsbA0KPiBydW5zIHdoZW4gdGhlIGxvb3AgYnJl
YWtzIGF0IGsgPT0gMD8NCj4gDQo+IER1cmluZyBYRFBfUkVESVJFQ1QgdmlhIGRldm1hcCwgYnFf
ZW5xdWV1ZSgpIGNhbGxzIGJxX3htaXRfYWxsKCkgd2l0aA0KPiBmbGFncyA9PSAwIGVhY2ggdGlt
ZSBhIGJ1bGsgZmlsbHMgdXAuIElmIGFuIGVhcmxpZXIgYmF0Y2ggZmlsbHMgdHhfcmluZw0KPiB3
aXRob3V0IGZsdXNoaW5nLCB0aGUgbmV4dCBub24tZmx1c2ggYmF0Y2ggZmFpbHMgZW5ldGNfeGRw
X3R4KCkgb24gZnJhbWUNCj4gMCBhbmQgYnJlYWtzIHdpdGggayA9PSAwLg0KPiANCj4gV2l0aCBr
ID09IDAsIChrICYmIGsgPCBudW1fZnJhbWVzKSBza2lwcyB0aGUgZG9vcmJlbGwsIHNvIGhhcmR3
YXJlIGNhbm5vdA0KPiBkcmFpbiB0aGUgZWFybGllciBiYXRjaCBhbmQgc3Vic2VxdWVudCBub24t
Zmx1c2ggYmF0Y2hlcyBrZWVwIGRyb3BwaW5nDQo+IGZyYW1lcy4gRm9yIGNhbGxlcnMgbGlrZSBi
b25kX3hkcF94bWl0KCkgdGhhdCBwYXNzIG51bV9mcmFtZXMgPT0gMSB3aXRoDQo+IGZsYWdzID09
IDAsIChrICYmIGsgPCBudW1fZnJhbWVzKSBjYW4gbmV2ZXIgYmUgdHJ1ZSBhdCBhbGwuDQo+IA0K
PiBVc2luZyAoZmxhZ3MgJiBYRFBfWE1JVF9GTFVTSCkgfHwgayA8IG51bV9mcmFtZXMgd291bGQg
Zmx1c2ggcHJldmlvdXNseQ0KPiBxdWV1ZWQgZGVzY3JpcHRvcnMgb24gYW55IGVhcmx5IGJyZWFr
IHdoaWxlIHByZXNlcnZpbmcgYmF0Y2hpbmcgd2hlbiBhbGwNCj4gZnJhbWVzIGFyZSBxdWV1ZWQu
DQo+IA0KDQpNYWtlIHNlbnNlLCB3aWxsIHJlbW92ZSB0aGUgImsgJiYiIGd1YXJkLg0KDQo=
