Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797989036;
	b=dcW6Sy6jIaJ2Z8+XXlY8Kz8Wj4N2laE9SB9dlI/fblZ15q5uctH+gsNqvzMA0i9iOpi/
	 yeEDjUu1+IA91DVXOsrwlKjAFKWECJxUTBhhD06/FBUe64wbhikoBV9wmzt7l+GWf4de4
	 IIfaOV8fYFBZhsOHMB3GaR2G8XaDHdTkytpGJKRFRmO5BS/fO4BVXTIRzSAYHSYKQmO3U
	 GBte9vgN2C5pL46j8CzHB2D3dxaSeuOksfs0FAH5PfOD/UsznDADR64VhtIYd4S2F/oO8
	 OvBoKEmzMrVGcrtSDhl9e7lg9jjD9xa7QN29iy2/EIbs56CvuMGCQKQWsNJRVxanQdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989036;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=OMAaXeejo93iljDwsF2AzwoeEi5ZIrPX7VfrAPYjABU=;
	b=rwWE0pdq+T0JKVE1jY0YYLKnle+YkOTxrdnAaBuI0LdOaVasJplbQwuBAI0hHxnddFhV
	 TTiu625J1hNcmeKEGlfA+LydXzrdRGxZFUhor9/+DG5EK7rKrsS71RjK7tC5WaQYhbQ7W
	 X6KxypLGCDjkgkePEYs86gEQSKUs7Ix/EyW+P8JJ6Ad2ylK7JOJjDorSeCEXfXyKTqdSY
	 MwuFzWPX41JdSsQxoU5SV3BxiV07h6if7BYwgOMJXifbldlj0X7pIBYHdatzg53shEn7I
	 mcC1ti/k7oBK1E71HlxRpnF68I+dI7iOiZTSsaEgHUDfH7XdeeddWPCfDWLdIH0HtYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="F/5mh5Rq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.44
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012044.outbound.protection.outlook.com [52.103.32.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4C0606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 01:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=F/5mh5Rq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FqCtbf0biBwhWLh0C59R9RzfW0E7zMuSmI02N8HalDGwb/0fHbGfxfW/Q62puPng6HH4FOnXcA937fyGyChDpqxOo8sNXz7brwyMzM8InCCjEdcSNtYvrRSIHLCd/2MKlKjvdRMD6jvX6tKoy7dVUlJKNPNHndEbs6ikr/dbydodL/awraP8Gh/aBV9y1MZuRyhDl5WP6oThaz0n2AX6Y0dosOywGF2dqymsHlH6yExUufChap6zmR9kRpFBn8fL2dfgMr296iC/GT6OQenYjRiuNGr9yI8Z4Ma4kQiZcZYEBvuyi4bIdZI1AIyuyHuQHrjDpY6Seq1VB3b1C8mlOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OMAaXeejo93iljDwsF2AzwoeEi5ZIrPX7VfrAPYjABU=;
 b=USDk9Cmo8w/Javw/YmBh1PBF3Mw0EczZRFs3vqqW+LgiNpGQwXJmGe3yqXnfM54Hj/wOkxEMpDYwaHD/W2/V4edUYc10vFdg/ApSZa+wkPJSSDiO9EjsuRqxtLbv/8rfuoRqAtJYXIHyjN8G5aATtKVGbQ4FL21lo6GNWuH/wgnYu9E7PdchHqkPCMYlIbdIPplvHjrjBAfNSCqJhGSTcoecGWnxIqCZVqmL72dbS8fPSTtbn1toZSG4JCnPxV9Fpgf3TMPArTPIa917dydPvklpcir5bOJ7lPTe8LXG7pcjHuDkmsUBtUPEYjiqupt1DW4NX++EQ4nOJfdaeCrwjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OMAaXeejo93iljDwsF2AzwoeEi5ZIrPX7VfrAPYjABU=;
 b=F/5mh5Rq4IsNpe1hMtQSD7E0ukst9KsNVI3/0rUp5s26KsdEfvQ0xfsTVWORen3dxwFKxD6mxpb7QC7lLHkD2nlHt2X1V12dJ3GtEaWSxhqzlrbyODDyi43ZyywrUzkzJ1E1Utr0XR+8LacOTyJ4qRKbyvLA4+if6jpFjV3OiZB5I+OJH9YyAo28wJlZSvzXdhTWRzBVktBEyC6PpcOCfqCZwItAKMZaC56zsPU1tFREGoHTjCI/R5UkVa6TKPDfBNXWj8tmZSKO/A85hLVM/VNWMdwcKVJy5UFD9WTj8EP4GGuX/eTv24aaGDFD2KWOvIhSoYoAqLY9NHpgHa76yQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by VI0P194MB2894.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 01:23:53 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 01:23:53 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "bpf@vger.kernel.org" <bpf@vger.kernel.org>
CC: "eddyz87@gmail.com" <eddyz87@gmail.com>, "ast@kernel.org"
	<ast@kernel.org>, "daniel@iogearbox.net" <daniel@iogearbox.net>,
	"andrii@kernel.org" <andrii@kernel.org>
Subject: [BUG] bpf: loops accepted via scalar evolution have no runtime bound
 (soft lockup, unkillable task)
Thread-Topic: [BUG] bpf: loops accepted via scalar evolution have no runtime
 bound (soft lockup, unkillable task)
Thread-Index: AQHdknxFgSFexV1LuEaBxUUj4WJkzQ==
Date: Wed, 23 Dec 2026 01:23:53 +0000
Message-ID:
 <DU4P194MB2971C07C8BC80D8936112D98A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|VI0P194MB2894:EE_
x-ms-publictraffictype: Email
client-request-id: bc6ced1b-a099-41d0-8fbb-20ed83a0eaa6
request-id: 77cb64e0-9c8c-4d90-1164-08df60936806
x-ms-office365-filtering-correlation-id: 77cb64e0-9c8c-4d90-1164-08df60936806
x-ms-exchange-slblob-mailprops:
 WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vR4IZCXiLIANZCdywi/O0qmG5kRptwBBI8V46QXWb9E25ZHyLgrFyjCibRe+EoL/J7V7C1ypLV8J0LgmSJpMhg4n2y17MN/BzterYHZOGxlFCmf10NRGmVEzoyzttXfS+e8kCS4QTHbOHKM+fQMobmwrgHY73eY87tzKWkAFegEd5dOcLQ2oe0wEoCwMcA8UhooW6WDL45nJO+Bcy02MlEN1u8LrWQ4H/3YRewp3m8JtUfFgL28+ZZlDXfanuKxrsVL0XVc9S+zZsX7aQmKCOLoum41IiMgxGGKIX1iUq+O7h39LYPCn7Dv3pQZf92Xi2gbQJpfzNafREa175to4CNNsbiGqqprh7dg4L2/KyvUbAnRXBkcKRcVfH6Ix9envZ+9cahSgnsSv+7uzbRud1TkNlaJBJpvde7eeVlXhu9PMT2PKtYvezpQPSRdCyj+nPC5/nGNeYPZ7TwOVmo9jM1Qv7d8mOYEd0aSJvARWKGKF4Im6ymplvIwOWN6SOYld+CrWSKdMD2jM1re2kgDfv4Sh/gKbK5331Hp4gTTm+y6jcwUWS2ami8oK9bPD1MGDXIJ1PpYZ6xloZdWuPLLzI4c14K30I34ONUm5mT35jY/geKdkvqD12kEIYtoR94DcJOLMi2tg++er6LsoPKhLtFC3l64KxZMM0gYAgWOT7DSqM+i8ru9RaCBdjCxJPeaW21KdlVAjr8ZXgRjxyd6BZx83iwasxw+TMK5cWaUxBYY8Y=
x-microsoft-antispam:
 BCL:0;ARA:14566002|30051999003|15080799012|20031999006|31061999003|24071999003|38102599003|8060799015|19110799012|8062599012|39105399006|41001999006|25010399006|4140399003|24021099003|55001999006|25031999004|22091999003|37011999003|24121999003|40105399003|25131999003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?pp4mFhrwgdqdyGcLrV8u7XO2vt04Y6p0hKVBV7JU4msLHKG5En6zAN4o/E3a?=
 =?us-ascii?Q?HDdtPm3gKLJ76bSQedKNsoCy+cE29km1XYMUXogOc6ooz0XEyqtQU5POrt8S?=
 =?us-ascii?Q?Wi6wLP7BegheCTDitxxg/SCYk6bXIeyE8CL87RbF5BdGFN0nqBOZZxBLXAM+?=
 =?us-ascii?Q?tiD1Y78ltjHtl2XcekRv89EiU1YdftABqY/ZgnvDWAvQEjCkWZSvj3tDbODR?=
 =?us-ascii?Q?+HttZto8zGGyI7/t4oX+6yJTGI/q9MD6MEa8kkv/ZDJ9UySww4OaSIWSya0a?=
 =?us-ascii?Q?4N3SaHeLJ+MZnuUvkM1yiZKn5qc3ssLnZNBf526TlkECznWi/YrFsl//1NjT?=
 =?us-ascii?Q?gGZfV/e2WvTtLgj/PRyaech1kVSqss1KM4iOreeftPAgN82KHzjF6shW/ySS?=
 =?us-ascii?Q?8aWkmeh6q/IsC6ZVpY89L0XebSrBagEEOP4G6NiQoL0s38+GkhEsFIO5WYgx?=
 =?us-ascii?Q?7ijiQ4BDz5owykwq/doKNtFK3j6sZ/RYcXN1u+gZqwTg6Q2Yy/ouP0wIIeiG?=
 =?us-ascii?Q?GOZXaQYBXD+uVgiO145UVG3iiYrGWtAKQ1NF1PzU4jg5DM5S4FWIPDmEdbVL?=
 =?us-ascii?Q?8AwcNhHS+coZhiAZwXXOzPxPz4GZvWSRCQkGi5VjRzGByKQPssTXV7jwsu00?=
 =?us-ascii?Q?mSiZEotSNeyHwjrr5WwCcwoxNf4Ag06acbM/y63etijeBwI6UH4h19P56d8d?=
 =?us-ascii?Q?F4Dfp8NDU6V7B29huz0e6T0Bi/HmeqI8ytOKMLqvGP/+f/KX1ZoHUkEGo5du?=
 =?us-ascii?Q?VayY2qTBnNAj209nroUGh+innvlbRzuiG1+oNkBbKftDfMhFjpzukCHqpivU?=
 =?us-ascii?Q?wt5SvOhf/qHT4MFhbumYcpp6ehgFhnOzrb3c+cVsUJ1XlTDeSKYY5tpR357v?=
 =?us-ascii?Q?73ay5oUrVYiqXJO/UvczEQ0WK04/tmjwGLpqvDhuSKzdYqjuVyj69esi7pvE?=
 =?us-ascii?Q?GKkWbS8i9h2/eyXhTwTRyFTD7dy97usVDS+l0QMOyyqM16vDDPY9CzBsTmHT?=
 =?us-ascii?Q?5Ygh7hfyRYph+cichLtecHQdYeppwECZM3hoBvzKaiQF2w3j7eY3D+wzNqsw?=
 =?us-ascii?Q?JJY5OYx9DaEwm8/844+AX/lJKWrkAtoThBqHau0QwgeDaAuTJ4O6NmOXsTqK?=
 =?us-ascii?Q?QxktlDKuTqQ3Q5LzVCNZ4R2r3GKvqK7+pnIJMbBex6zV0SxksLAMfWzVpo+i?=
 =?us-ascii?Q?TgNOJvXMazTPDmKnuJ6XMLp0khX+hUNuwtvt54EeJb8lPRo5a6MrFjb3ijks?=
 =?us-ascii?Q?D2g0IrqlocW6ctRRAKZdEblFam68VCNh8ZDsWx3D4Q=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ISKbxPBNY7m6TrVSdAKaovUYWoELqLJKrzNr9m7Ide6M0N0LrR4ckGgzL+8s?=
 =?us-ascii?Q?5l8yENLXlkjEA0XMCkWPk/f0FYZV4UYM6qi+TBPGO/+78oDEy1Lz+TFyCpc2?=
 =?us-ascii?Q?IqQ27bvBw/nsFbbhAho3nQG7ltP+JrpoG23Rehwdfhj1I0tpkqlk3Q3kbMEU?=
 =?us-ascii?Q?NJlJotdBf/zOIkz82CCWqDxkQzazIuG0KejyxItJSEkYbnuoa9jxkiIzv2a0?=
 =?us-ascii?Q?19JvWSzxhoihfKuQJNTy51cfhGPSYccxFipgP8jETv4n0BRbKToX2iWpvsxG?=
 =?us-ascii?Q?7PHEfNmD9SG7mCU/4svDSk8JkpZ76os0BZXImRNMANxSPFqvC5kXA4r2roru?=
 =?us-ascii?Q?aPUcOqXpbI6B10FzoqXZQm6eN5BrTDPm59L/ckCpVMz+p5fXhyFukF/R0WQs?=
 =?us-ascii?Q?QiL7yoiHu+KMAX9KtRu/xxrVKAYUKfuUqkXZeCOV3Wdw4Ko6/Pzk/DbVMGwM?=
 =?us-ascii?Q?iysc8LlWNpJszk0nclTXz3G6xe7kryC+Y3S5JldD9DSCwEhwDoR2jvwQxpx7?=
 =?us-ascii?Q?nsoXWGbcxza70kCYkdmUnG5jgyvJgUKG3FH95LMnStmPiEBz36wN/ogT86BC?=
 =?us-ascii?Q?JAqFUSipXu1Tpuz5E5Cwhw6dsv9SrcNKrLL9I9sbrrtwQG+20VPb7BF9eMhv?=
 =?us-ascii?Q?wA2dW8ISGFtHtJ/mDhoRfoeEYVJnRerv711ybJzNtEvYOJf8eXGLLIXH6rYE?=
 =?us-ascii?Q?8UMbotTqvIvMsdSoGUNMnDkH+ieAujEKvuqwFU8jLM8+PShqHbCiBS8VtKC4?=
 =?us-ascii?Q?vJUaiOcJPQQoWRDjg+LPknqNrCV96fqgIrWGHavMICuprDMPa14F8WY2UeqZ?=
 =?us-ascii?Q?Klk3c9enpcj2bK6zdDrtJxFN1mImmEKSSxxVg2TLhAll8J5u6UalzpnPLEpW?=
 =?us-ascii?Q?ysYPDz9FshQ/Z/INsY+98e4aPGK159aZHeWE55/ckY3CNricXBgu6JiMJs5J?=
 =?us-ascii?Q?QHva34Bk5eY3ZoqgMCM4sCBWrDGJZBGv+Ia2wp0xCrnXl+PR6LFWT4dbTqGq?=
 =?us-ascii?Q?1Npn/f5If4MZmkQxrgBN/y2S11iJ8iZyq7sjWDPWXxZ9SD/5Emgc0dcyjamW?=
 =?us-ascii?Q?MSIQmJrooQUXg/LCTrGzsS9emD4Lsww4HPTUKcJc6gxw/8CLu8Wigc/+R1X6?=
 =?us-ascii?Q?3NTIUph0KelYiN0NRa4uPzB+YvoQX7nF8TxRlUqQUNJt/2hbD7tPNafoPhok?=
 =?us-ascii?Q?gUYGaelaV+9rkKH0xW+zPqSLBxg3eqKwlZR9nxxp2EmrMJ5gR49IakUxBh9u?=
 =?us-ascii?Q?2h25UpFI+VRCTTUig9nQCpAVvf2wY9hUMta0MDHvqsomAL/zrrg7K/OIQyrJ?=
 =?us-ascii?Q?bQLq/doKGoj+qTTTAYbdJsUbd2yKUxbeo9bdaaO+ytnr5tk2L8LwbwLBQcVX?=
 =?us-ascii?Q?lLGZ2dHRN/7VjUOsLtP7bm87Pd2G?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 77cb64e0-9c8c-4d90-1164-08df60936806
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 01:23:53.1329
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P194MB2894

Hi,=0A=
=0A=
Since the scalar evolution (SCEV) loop analysis landed for 7.4, a=0A=
CAP_BPF program can contain a loop of up to ~2^32 iterations, and=0A=
loops can nest. The verifier accepts it after processing a handful of=0A=
instructions, and nothing bounds how long it runs. A two-level nested=0A=
counter loop is accepted with 13 instructions processed. Its estimated=0A=
runtime is decades. Under test_run it trips the soft-lockup watchdog,=0A=
and the task cannot be killed.=0A=
=0A=
This needs CAP_BPF (back-edges are only allowed for bpf_capable), so=0A=
I am reporting it here rather than to security@.=0A=
=0A=
Reproduced on=0A=
  - v7.4 (87b69755cfd3), arm64, PREEMPT_RCU=3Dy: RCU stall=0A=
  - torvalds/master c912c0c963de, x86-64, PREEMPT_LAZY=3Dy, TREE_RCU:=0A=
    soft lockup=0A=
=0A=
Both are KASAN builds in QEMU. KASAN reported nothing; this is a=0A=
liveness issue, not memory safety.=0A=
=0A=
Program (socket filter, loaded and run with BPF_PROG_TEST_RUN):=0A=
=0A=
    r9 =3D 0=0A=
    r6 =3D 0=0A=
    r7 =3D 0x7fffffff=0A=
    r5 =3D 0x7fffffff          /* outer bound */=0A=
  4: r8 =3D 0                  /* outer header */=0A=
  5: r8 +=3D 1                 /* inner header */=0A=
    if r8 < r7 goto 5=0A=
    r6 +=3D 1=0A=
    if r6 < r5 goto 4=0A=
    r0 =3D r6=0A=
    exit=0A=
=0A=
Verifier log (log_level=3D2):=0A=
=0A=
  loop header at 4, header_count is 2147483647=0A=
  loop header at 5, header_count is 2147483647=0A=
  processed 13 insns (limit 1000000) max_states_per_insn 1 total_states 4 p=
eak_states 6 mark_read 0=0A=
=0A=
The single loop on its own (w6 +=3D 1 while w6 < 0x7fffffff) processes 7=0A=
insns and runs for 0.53 s (arm64) / 1.9 s (x86 KASAN) per test_run.=0A=
The nested one is about 2^62 iterations. At the measured 0.27 ns per=0A=
iteration that is roughly 39 years.=0A=
=0A=
master, x86-64 (nightly KASAN build, gcc 14.2.0, QEMU 2 vCPU):=0A=
=0A=
  watchdog: BUG: soft lockup - CPU#1 stuck for 48s! [longloop:191]=0A=
  CPU: 1 UID: 0 PID: 191 Comm: longloop Tainted: G             L      7.4.0=
-kasan-minimal #18 PREEMPTLAZY=0A=
  RIP: 0010:bpf_prog_b7688a8f8a02d13e+0x27/0x43=0A=
  Call Trace:=0A=
   <TASK>=0A=
   bpf_test_run+0x3b2/0x4d0=0A=
   bpf_prog_test_run_skb+0xeec/0x13b0=0A=
=0A=
The task was still in state R 5 s after SIGKILL.=0A=
=0A=
v7.4, arm64 (PREEMPT_RCU=3Dy):=0A=
=0A=
  rcu: INFO: rcu_preempt self-detected stall on CPU=0A=
  CPU: 5 UID: 0 PID: 112 Comm: longloop Not tainted 7.4.0 #5 PREEMPT(lazy)=
=0A=
  pc : bpf_prog_b7688a8f8a02d13e+0x40/0x80=0A=
  lr : bpf_test_run+0x370/0x660=0A=
=0A=
Why=0A=
---=0A=
=0A=
The SCEV trip count (max_header_count =3D backedge_taken_count + 1 in=0A=
kernel/bpf/scev.c) is only used to bound register ranges=0A=
(linear_bounds(), widening, clamping). It is not turned into a runtime=0A=
budget.=0A=
=0A=
Commit 6ccf49f79327 ("bpf: Use SCEV to widen bounded loops") says=0A=
is_state_visited() "treats a loop proven to terminate like an=0A=
iterator-based loop". The iterator-style loops are bounded at runtime:=0A=
  - bpf_loop() and bpf_iter_num are capped at BPF_MAX_LOOPS (8M);=0A=
  - may_goto has its BPF_MAX_LOOPS budget or the timed variant.=0A=
=0A=
Before SCEV, a bounded loop was walked iteration by iteration. That=0A=
bound its runtime indirectly through the 1M processed-instruction=0A=
limit. SCEV loops get neither kind of bound.=0A=
=0A=
In test_run, bpf_test_timer_enter() uses rcu_read_lock_dont_migrate().=0A=
On !PREEMPT_RCU kernels that is a preemption-disabled section.=0A=
bpf_test_timer_continue() checks signal_pending()/need_resched() only=0A=
between repeats. So a single run holds the CPU with preemption=0A=
disabled until the loop finishes, and SIGKILL waits for it. On=0A=
PREEMPT_RCU kernels the run is preemptible but stays in an RCU=0A=
read-side section, hence the RCU stall instead.=0A=
=0A=
Impact=0A=
------=0A=
=0A=
Privileged only, and CAP_BPF + CAP_PERFMON already gives a lot. Still:=0A=
  - With a BPF token that delegates CAP_BPF to a container, one tenant=0A=
    can occupy a host CPU, unkillably, for as long as it wants.=0A=
  - softlockup_panic=3D1 or panic_on_rcu_stall=3D1, which some fleets set,=
=0A=
    turns this into a host panic. (Not tested here.)=0A=
  - I only tested test_run. The same loop attached to XDP/tc or a busy=0A=
    tracepoint should stall that context too. (Inferred, not tested.)=0A=
=0A=
Possible fixes (not implemented)=0A=
--------------------------------=0A=
=0A=
1. Instrument SCEV back-edges like may_goto: a per-iteration=0A=
   countdown, or the timed variant. The exact trip count is still used=0A=
   for ranges. This matches how iterators and may_goto behave already.=0A=
=0A=
2. Reject, or fall back to state exploration, when the product of the=0A=
   nested header counts exceeds BPF_MAX_LOOPS. There is no runtime=0A=
   cost, but it changes which programs load.=0A=
=0A=
Was an unbounded runtime intended for SCEV loops? I am happy to test a=0A=
patch. I can also try to prototype (1) if that direction is preferred.=0A=
=0A=
Reproducer (also used for the logs above):=0A=
=0A=
-----8<----- longloop.c -----8<-----=0A=
// SPDX-License-Identifier: GPL-2.0=0A=
/* Probe: runtime of SCEV-accepted long loops (single and nested). */=0A=
#define _GNU_SOURCE=0A=
#include <errno.h>=0A=
#include <linux/bpf.h>=0A=
#include <stdint.h>=0A=
#include <stdio.h>=0A=
#include <stdlib.h>=0A=
#include <string.h>=0A=
#include <sys/syscall.h>=0A=
#include <unistd.h>=0A=
=0A=
static struct bpf_insn P[64]; static int N;=0A=
static void E(uint8_t c, uint8_t d, uint8_t s, int16_t o, int32_t i)=0A=
{ P[N].code =3D c; P[N].dst_reg =3D d; P[N].src_reg =3D s; P[N].off =3D o; =
P[N].imm =3D i; N++; }=0A=
static int sys_bpf(int cmd, union bpf_attr *a) { return syscall(__NR_bpf, c=
md, a, sizeof(*a)); }=0A=
static char logb[1 << 20];=0A=
=0A=
static int load(const char *name)=0A=
{=0A=
	union bpf_attr a; memset(&a, 0, sizeof(a));=0A=
	a.prog_type =3D BPF_PROG_TYPE_SOCKET_FILTER; a.insns =3D (uintptr_t)P; a.i=
nsn_cnt =3D N;=0A=
	a.license =3D (uintptr_t)"GPL"; a.log_level =3D 2; a.log_buf =3D (uintptr_=
t)logb; a.log_size =3D sizeof(logb);=0A=
	int fd =3D sys_bpf(BPF_PROG_LOAD, &a);=0A=
	if (fd < 0 && errno =3D=3D ENOSPC) {=0A=
		a.log_level =3D 0; a.log_buf =3D 0; a.log_size =3D 0;=0A=
		fd =3D sys_bpf(BPF_PROG_LOAD, &a);=0A=
		printf("%s: (log overflow, reloaded without log) load fd=3D%d errno=3D%d\=
n", name, fd, fd < 0 ? errno : 0);=0A=
		return fd;=0A=
	}=0A=
	printf("%s: load fd=3D%d errno=3D%d\n", name, fd, fd < 0 ? errno : 0);=0A=
	for (char *p =3D logb; (p =3D strstr(p, "loop header at")); p++) {=0A=
		char *e =3D strchr(p, '\n'); if (!e) break;=0A=
		if (strstr(p, "header_count") && strstr(p, "header_count") < e) printf(" =
 %.*s\n", (int)(e - p), p);=0A=
	}=0A=
	char *pr =3D strstr(logb, "processed "); if (pr) printf("  %.*s\n", (int)(=
strchr(pr, '\n') - pr), pr);=0A=
	if (fd < 0) printf("%s\n", logb + (strlen(logb) > 600 ? strlen(logb) - 600=
 : 0));=0A=
	return fd;=0A=
}=0A=
=0A=
static void run(int fd, const char *name)=0A=
{=0A=
	unsigned char pkt[64] =3D {0};=0A=
	union bpf_attr x; memset(&x, 0, sizeof(x));=0A=
	x.test.prog_fd =3D fd; x.test.data_in =3D (uintptr_t)pkt; x.test.data_size=
_in =3D sizeof(pkt); x.test.repeat =3D 1;=0A=
	int r =3D sys_bpf(BPF_PROG_TEST_RUN, &x);=0A=
	printf("%s: test_run r=3D%d errno=3D%d retval=3D%u duration=3D%u ns\n", na=
me, r, r ? errno : 0, x.test.retval, x.test.duration);=0A=
}=0A=
=0A=
int main(int argc, char **argv)=0A=
{=0A=
	setvbuf(stdout, NULL, _IONBF, 0);=0A=
	/* single: w6 =3D 0; do { w6 +=3D 1 } while (w6 < 0x7fffffff); r0 =3D w6 *=
/=0A=
	N =3D 0;=0A=
	E(BPF_ALU64 | BPF_MOV | BPF_K, 6, 0, 0, 0);=0A=
	E(BPF_ALU64 | BPF_MOV | BPF_K, 7, 0, 0, 0x7fffffff);=0A=
	E(BPF_ALU | BPF_ADD | BPF_K, 6, 0, 0, 1);=0A=
	E(BPF_JMP32 | BPF_JLT | BPF_X, 6, 7, -2, 0);=0A=
	E(BPF_ALU64 | BPF_MOV | BPF_X, 0, 6, 0, 0);=0A=
	E(BPF_JMP | BPF_EXIT, 0, 0, 0, 0);=0A=
	int f1 =3D load("single_2^31");=0A=
	if (f1 >=3D 0) run(f1, "single_2^31");=0A=
=0A=
	static const int outers[] =3D { 100, 1000, 100000, 0x7fffffff };=0A=
	int keep =3D -1;=0A=
	for (unsigned k =3D 0; k < sizeof(outers) / sizeof(outers[0]); k++) {=0A=
		char nm[64]; snprintf(nm, sizeof(nm), "nested_outer=3D%d_inner=3D2^31", o=
uters[k]);=0A=
		N =3D 0;=0A=
		E(BPF_ALU64 | BPF_MOV | BPF_K, 9, 0, 0, 0);=0A=
		E(BPF_ALU64 | BPF_MOV | BPF_K, 6, 0, 0, 0);=0A=
		E(BPF_ALU64 | BPF_MOV | BPF_K, 7, 0, 0, 0x7fffffff);=0A=
		E(BPF_ALU64 | BPF_MOV | BPF_K, 5, 0, 0, outers[k]);=0A=
		E(BPF_ALU64 | BPF_MOV | BPF_K, 8, 0, 0, 0);      /* outer header (4) */=
=0A=
		E(BPF_ALU64 | BPF_ADD | BPF_K, 8, 0, 0, 1);      /* inner header (5) */=
=0A=
		E(BPF_JMP | BPF_JLT | BPF_X, 8, 7, -2, 0);       /* -> 5 */=0A=
		E(BPF_ALU64 | BPF_ADD | BPF_K, 6, 0, 0, 1);=0A=
		E(BPF_JMP | BPF_JLT | BPF_X, 6, 5, -5, 0);       /* -> 4 */=0A=
		E(BPF_ALU64 | BPF_MOV | BPF_X, 0, 6, 0, 0);=0A=
		E(BPF_JMP | BPF_EXIT, 0, 0, 0, 0);=0A=
		int f =3D load(nm);=0A=
		if (f >=3D 0) keep =3D f;=0A=
	}=0A=
	if (keep >=3D 0 && argc > 1 && !strcmp(argv[1], "run-nested")) {=0A=
		printf("running largest accepted nested program...\n");=0A=
		run(keep, "nested");=0A=
	}=0A=
	return 0;=0A=
}=0A=
-----8<-----=0A=
=0A=
  gcc -O2 -static longloop.c -o longloop=0A=
  ./longloop             # load-only: prints verifier counts, runs the sing=
le loop=0A=
  ./longloop run-nested  # also runs the largest accepted nested program=0A=
=0A=
Context: I found this while fuzzing the SCEV range analysis=0A=
differentially. That was 48,000 generated loop programs (27,873=0A=
accepted, 60,134 JIT runs) checked against an exact model, plus KASAN.=0A=
It found no soundness issue: verifier_scev 202/202, test_progs -t=0A=
verifier and test_verifier all pass on the same kernel. The runtime=0A=
gap came from looking at the top of the accepted range rather than at=0A=
range correctness.=0A=
=0A=
Thanks,=0A=
James Sawyer=0A=
