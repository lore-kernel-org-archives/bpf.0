Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798620176;
	b=Vv4dUO2Mo/QgVrprM/1LiVPuMqKONIBR8zPlpbHJ7SL7S8DWTlJC4P9TxgGGxydK4uw3
	 MaNPDKuzYmuzzpj9Q1I/kL9Es7tl/oY3R83UvmpZTqV0BAxGIZJ7p+YWPCcZML3M3uHJa
	 f5m9VN8ZFktVqmifJf3f21AZUU+hkDUytT0x7N9BJLpzTmPPNfR0CsU4frir0XCTWlJ2p
	 anSgaRlIRHlSdXvM5egH0BIRzNT7ZgIjTNLiGeOYP0vDwHrs4rzysgvmRAW4L6JBSsgsj
	 hrb1cuVzUv/nEjCFP6iKfQPlsLE2cZ5+IKPfPbeIyYNWPVThJn/clyt0kEDDAyMMkpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620176;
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
	bh=of4lzi4970P5l2Jhsmpwos3w2P+icQZAxYhtSiFSFAs=;
	b=Vsr+XjxO5JzTHrXl0XulPjz6buqSPRaXOlxYa8njsuCCWB4Yc9xg9mEeZMjvlRnmCG7u
	 1cbw/7SQBAf/BuKpLLV/ow11Q7jhsQmhS0vaWkys0buIKu9x+VmHbprULPGhf55oaVj3Z
	 thS3Bovo2sDlLgsqol2U9ic1i/hwVQQ351/SKb1ym6BkgwDjsVPqX6tUTCL+2Md98xe/G
	 VILXBpJ5bWVgdwE+JHYH/k2JycDlWH0AmKYk9vn7NqIc9XpTENudcNIW3/b2/iFJ58nVQ
	 662l+l3hQpsjQmIgYR+L2YYbvY5gWYcvwy0Yug6A+aGwqIAYELCxjLWuWyxaxRBgoaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZpmsLmaS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.43
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011043.outbound.protection.outlook.com [40.107.130.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C3B606A335;
	Wed, 30 Dec 2026 08:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C3B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZpmsLmaS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bX7JcoyL0YiFB2N4GaGMrJIwa+tByEMZlaqpIldu6AK0c/eQGqnAmegMQ0dGrfYhdH7TCVVo0wXbGHlC0q4fW039EsjERAGt/W1lmXFTK+CCMJ0oCNBKACZOknas96J8Qd0mCyRTOEcSW7sjdwJx1heeo2uhrZrmi6GjQR0qe3zneh72Es+Uyhh6CJojIRAa5TkydBcqp4vR1qbxTyw3eqcVisER7rYUMJoBiDiRaSE6ISIJamy6WwjlzeiSXZGI5zsFpbFHfRVr4ZB3CCKt6NX8NGodkIte+kr2IQbml5HuuI8zRxUAJPaS7qcmMVahXRkOcsY8pdj0N+KbZqZp2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=of4lzi4970P5l2Jhsmpwos3w2P+icQZAxYhtSiFSFAs=;
 b=XJV14f+cMMd3u0shgtG6yp5wZojMpksOt7KvCSn1n/0CenGcvYB4HAlMQNyuVFh96vyVtCY72LU5KRkXS+qww5RG3aORalWZUkD4kRLKKpOaKpDzsODd8OaEBGEKTYvVNB3XZoKBVMuqQSd9aylQJg2jnmAuJKxkEGS0Lq/a2nT7fhHWUGxhy+JAt7KxBpglHSAdlZFTRL6r93HvboZpJbDD05jKarMyYONv0jnZX1QfaXLh8h7fJi+AmJi+cotbU1ZjS5t+ZDVmaay+DHvg7u9aYxAFc8HFKqS/h67gGYI5cIvZ2oV9sRq+7OVwicqcalYTHjpiQ/lnEkgip/v1/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=of4lzi4970P5l2Jhsmpwos3w2P+icQZAxYhtSiFSFAs=;
 b=ZpmsLmaS4rg4WhfK8uNd6BEKNhRORVyP4Uqo2uJz1gfxt7xQEmf63asKwf5QWBx0O4Eu054Qq9LKAjsO0FPLNXhkutjvoPg2OA2Xqk5CDeDH9Q2w1praABtb6NDp5yH8blAJxdlTavN9NqmvkJ1lxZMjHdCEHKkWN99YigjEP4gRmNmVK7+ZJWE3phK1WR7ybmQYPTnyCKQddfUKd5aJA+q/gbgnZPxLEPQqkcggs6vaU364aRlhoIrgwDvH11HzqpINUAjrNAqC7B/0GrC4ZYaSGvCujzqbOKCggrbHnHlvFEs7XWAU7UmkO8YA16U2eHcvwT2fy1I9JkqBRiTuOg==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by GV1PR04MB11528.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 08:42:51 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 08:42:51 +0000
From: "Wei Fang (OSS)" <wei.fang@oss.nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, "Frank.Li@kernel.org" <Frank.Li@kernel.org>, Vladimir
 Oltean <vladimir.oltean@nxp.com>, Networking <netdev@vger.kernel.org>
Subject: RE: [PATCH net 08/11] net: enetc: honour XDP buffer adjustments on
 XDP_TX
Thread-Topic: [PATCH net 08/11] net: enetc: honour XDP buffer adjustments on
 XDP_TX
Thread-Index: AQHdlze8nAIfyA8rD0ifuCOAwYRWpbd003+AgABxkSA=
Date: Wed, 30 Dec 2026 08:42:51 +0000
Message-ID:
 <AS4PR04MB933815539814B18F883D57598820A@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <20261229020022.2017011-9-wei.fang@oss.nxp.com>
 <sashiko-outbox-292241@kernel.org>
In-Reply-To: <sashiko-outbox-292241@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|GV1PR04MB11528:EE_
x-ms-publictraffictype: Email
client-request-id: 344eff24-713d-4349-a5dd-8fbf569656bf
request-id: 7e99740b-1af1-4931-675d-08df6650e3bc
x-ms-office365-filtering-correlation-id: 7e99740b-1af1-4931-675d-08df6650e3bc
x-ms-exchange-sharedmailbox-routingagent-processed: True
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|366016|23010399003|376014|19092799006|1800799024|11063799006|4143699003|56012099006|38070700021|22082099003|18002099003|261026121527099003|261009223027099003|261021121427099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 LUklIN7DdhLKGOaeqJLXDWwDhYeyWCfvs2HJ+PeLPvS6dC+mSnqrZY7fPcmtH6BOCNn0m8pZodoMHQa4pZX/oLI6gcB+4r+vXaeevBl2MftXt3K7uHgsep2ktmU9DrEz+f0SJkbXZxUOZmEETIxMHKcCjASVWmvIL35kpeSzKomdT52ANzU2DN8ki0j+QOoGy7aRiBapI1a0W2OgeXTgaYg/gndeIaFc70Xlc6pAE80QRNrxQjSAEHriNy3lGfo3K+6h5BEmBUzh5NgvlOx1WUsNO/45yCj9gvM+b+VrN8BdeFxlEYSMI61JXsuRa/kCSkIIsR33eDLdbZT+ZjaHtsN1ed1dOgDrwePtGEkeGG3PGBbF7OUx734cq/6U2i6T+lA2KS/TsIiZIv1knpMDem5hp/1ld86tMgq/N0ZwsvtzmRbvM0sgdGPZ0KnXa1YKV206y/FpeQqm/M7J9d/giZKsWQjmhw+51Bez9aSTytPjqU8ezQxERWr+BswUaWSHwD2G5/orr99GKPGoogaPKGahLtAM4t0gkuqqI0sBDPATK3mXNDLmWtYaKa31z7Hu7xukVvjq1dFP9Yhf1ZHowD/nlhoTpsHAsH/+eiq3MqxKXAQZN4HZrUCrdcMNIvWU4NS7KMqAzDXAl/wPXn/ytDPXRhqghRq+VJs77kWS93dp/9TDiF6TL+MSmbnN1oc6ZAQ2RmnDVc6pYpIn8/Nlihk1LFy07mcSN52c7oICYGc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(19092799006)(1800799024)(11063799006)(4143699003)(56012099006)(38070700021)(22082099003)(18002099003)(261026121527099003)(261009223027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QlRyT1VPbGZBM2lKU2lSOFBGUWt0VGFGWmN1MVZvYmFlRW1PdzZKSjFSTnk2?=
 =?utf-8?B?VXhDSXdnN21venU3bHVTYWsvb1RBYzd3WnNHMG9Uam1NSVF3Qjg4dkoyckFm?=
 =?utf-8?B?TndFdlNoNHNxaDBGelhYWjZtOGJzdVBRckRxOWdRZnVHd2sxUWp3V3pBREYw?=
 =?utf-8?B?R3ZzZFNyR2NBM0c0V1J0L0xtWjY3MlZXOG0wWmpNYk5YSUlOMEF3WEZMOHdI?=
 =?utf-8?B?S2syM1BYL0tnOVY3NExGM3ZqaEdVSjd4RDU2QW8vWStoc2NkS3h0QTNobHh3?=
 =?utf-8?B?REVYVnc4N20zZng5ajlKUmg5cHZQVDNPcXFlTy9lRUI5WlFSODhXem1pa1Av?=
 =?utf-8?B?SHJUSkVzZ09BaVRLL3gyYWhUMzNEek5kcDJsMS9aVVFBcC9VZHJBSndBTEJj?=
 =?utf-8?B?b09CdjZaSHN1NTdlRDVpRVhvUll1Z09XOG5vUjZlcUZkNXNMRS92NVFxZzE5?=
 =?utf-8?B?TU9RZk4xc0t5NFd5RmRDTEIxRkNJekxLZGZCUHNmSUZONUxxY0g3bHI3VmhM?=
 =?utf-8?B?M2Vob24xbks4anlYU2lXZnFxVzNld3dHNUp5Zm12QXFVN2FXZkpncUdaU0w3?=
 =?utf-8?B?bXlFOWJwNTNRdThsRy91RHlYUDBNNU52UVg3Q0RaK3JDWklYbmVtbUJrRHll?=
 =?utf-8?B?UURHd3RMNzlZWUtjcFJjc3liTEJuUXpJaW5KczY1NjdDOGpxZ3h3S25Yd1gr?=
 =?utf-8?B?NUtEb2FpTk9NTDZvbGtzL1dpTUhPbnhFbWRCN0JXdUs3dXNsd0NGVnhaWnQ3?=
 =?utf-8?B?d1p6bitQV3c2UUZ2ejFtaUNQMEhzVEtqYk1kdmRpNFZhbkRCb0VHSTdNdEx2?=
 =?utf-8?B?NDN6dkNPeDdaZXZTZGtzYklaL0tLWE5iR0VZWnRKRXBocHJ0THRJVU9RdFJK?=
 =?utf-8?B?blBjV2FqcllYOXh0SFJTM25rMzFUekdndVMrMHdMa0ZLMC8xaGtRRUNRMURW?=
 =?utf-8?B?blZIdVFkcnN4QUZtaERBeTBvNXpBWFliOHlac2hFUHQwY0ttSG5vdmNmVFlz?=
 =?utf-8?B?bkVSeUFRTmlCTWh4YTlsTUV2TU0yQ3BVL3BTL3pMTnkvb0tmTlJPdFpzQzF3?=
 =?utf-8?B?aEFWbDA0ZXl5QW91TUgwUHpScFNqV2xTNGRYU2pFNDUrakRoY3ZzMytESzlR?=
 =?utf-8?B?MUVpRU1KYVB1WXpGOWJTOW9KajZwa2tpOUhRSWhlM2ozTXBNdUQ2NHRrYmhZ?=
 =?utf-8?B?YkZjUGFLRmZxakw4R1QrekJlNVgxb2NDM21JK0ljdmQwU050Q0dURzVINmh5?=
 =?utf-8?B?cEpsdjRqSWVPOWt0ekVGdTNsaHdJNDZZYVd4WnhmN2hubzNNY2cyRGZReGZX?=
 =?utf-8?B?bkVBVEorOUx2ZUJtRGZzaWNPcjVPWmtscmNUd3JyMUpOS3pRMUNPdGhXMklM?=
 =?utf-8?B?b0pSNi9lc1VJZnpGQjhSL3BKZE5KejlXdmhiSlVVN0hYL3RTSkpHeXU3SmpG?=
 =?utf-8?B?TXczTm1UUWMvVE9QQjdYU0RtMXB0REZIWUNQNjVycXFYL1JFSUNCN0hmZFlL?=
 =?utf-8?B?WTY2NUl1VEVYcnRaR2h5YWI1WjFNVUdkeW1QNlNsejNwbEJ1QW8wUGRwSGsx?=
 =?utf-8?B?MjM0TnpIYkFQME54OWtLSW5zL2pNY3pKVnpaYzNtS0RrcjB2NTg4QkNodVdi?=
 =?utf-8?B?YVgva284RE5JVkRrZVZTelFJQXYzMHNzdHlhWWFEc2FMcmtNMmJ4d2hnRi94?=
 =?utf-8?B?bFJMRnNXRS9nK1ZMQ2Q3c1JvazRNUXgvOGF4UmdaU20zY1pnNTNMUVpkekkr?=
 =?utf-8?B?d3gzU1VrRDVoRFNhT3lIdXh4T3l6Mk1vQnptZnJaN2liN0tOSVZPQitieUti?=
 =?utf-8?B?aThiMGJ0RmVpYmdPbnl4V3ExWldzaXhVaWZPamVCT3NubjlhWFB0dTN1TkEw?=
 =?utf-8?B?TU1NQzlvV1kxMVdLSUlZckZuTlJBMHQxSjhSK1Jxa09USjhrQnI1MzhxenpZ?=
 =?utf-8?B?dWNhc0xuWFU0eWpUTk8yYnF0RDROYXJYa0VmY0N4Zll4MnRiV2cwK2tPblZj?=
 =?utf-8?B?dkVlc0V0WVMxdjBMdmZrb0FhZFcxd1JMN3V2Z1BBM25rQ0UrZEVjYm02VDln?=
 =?utf-8?B?ZWovMkpIT1ZLa0ZaTmZsQlZQUVJlNVlkWjd1em4xUW4vVjMxRzVCUStlZ094?=
 =?utf-8?B?K2JZQmY1UGRwRnBhenpleGlFTmZiUkdBZWR4S2JaUytIOG9UYmM1Q2JKSFQ3?=
 =?utf-8?B?dk43a2U1VEhYWVBXemNjZS9GWGpRSEw0S09MSmVJbmZiYXRHWWRjRWFBOWVT?=
 =?utf-8?B?Ukh4L1RXU2NHWlJCLzhIM0JVMFlSZWZmOS9NWHlEc1BYNHpqQVpKOFNYTjc4?=
 =?utf-8?Q?0ulSHFNMOzrIaYu0J2?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e99740b-1af1-4931-675d-08df6650e3bc
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 08:42:51.3992
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IoKj/U4/o4asZN8jHORXboFrQ07ztsBdsohdsFQQXvD4cVyxcLB2RBOk+6hDl9A4gNLtdAicy+ETH5by5uvmtw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB11528

PiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9mcmVlc2NhbGUvZW5ldGMvZW5l
dGMuYw0KPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9lbmV0Yy9lbmV0Yy5jDQo+
ID4gaW5kZXggZmZiMmU0OTIxNjNhMC4uZGFmYjM2ZjRiMzUyMyAxMDA2NDQNCj4gPiAtLS0gYS9k
cml2ZXJzL25ldC9ldGhlcm5ldC9mcmVlc2NhbGUvZW5ldGMvZW5ldGMuYw0KPiA+ICsrKyBiL2Ry
aXZlcnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9lbmV0Yy9lbmV0Yy5jDQo+IA0KPiBbIC4uLiBd
DQo+IA0KPiA+IEBAIC0xOTk3LDMwICsxOTk2LDQ4IEBAIHN0YXRpYyB2b2lkIGVuZXRjX2J1aWxk
X3hkcF9idWZmKHN0cnVjdA0KPiBlbmV0Y19iZHIgKnJ4X3JpbmcsIHUzMiBiZF9zdGF0dXMsDQo+
ID4gIH0NCj4gPg0KPiA+ICAvKiBDb252ZXJ0IFJYIGJ1ZmZlciBkZXNjcmlwdG9ycyB0byBUWCBi
dWZmZXIgZGVzY3JpcHRvcnMuIFRoZXNlIHdpbGwgYmUNCj4gPiAtICogcmVjeWNsZWQgYmFjayBp
bnRvIHRoZSBSWCByaW5nIGluIGVuZXRjX2NsZWFuX3R4X3JpbmcuDQo+ID4gKyAqIHJlY3ljbGVk
IGJhY2sgaW50byB0aGUgUlggcmluZyBpbiBlbmV0Y19jbGVhbl90eF9yaW5nLiBUaGUgZGF0YSBv
ZmZzZXQgYW5kDQo+ID4gKyAqIGxlbmd0aCBvZiBlYWNoIGJ1ZmZlciBhcmUgdGFrZW4gZnJvbSB0
aGUgeGRwX2J1ZmYsIGJlY2F1c2UgdGhlIEJQRg0KPiBwcm9ncmFtDQo+ID4gKyAqIG1heSBoYXZl
IGNoYW5nZWQgdGhlbS4NCj4gPiAgICovDQo+ID4gIHN0YXRpYyBpbnQgZW5ldGNfcnhfc3diZF90
b194ZHBfdHhfc3diZChzdHJ1Y3QgZW5ldGNfdHhfc3diZA0KPiAqeGRwX3R4X2FyciwNCj4gPiAg
CQkJCQlzdHJ1Y3QgZW5ldGNfYmRyICpyeF9yaW5nLA0KPiA+ICsJCQkJCXN0cnVjdCB4ZHBfYnVm
ZiAqeGRwX2J1ZmYsDQo+ID4gIAkJCQkJaW50IHJ4X3JpbmdfZmlyc3QsIGludCByeF9yaW5nX2xh
c3QpDQo+ID4gIHsNCj4gPiArCXN0cnVjdCBza2Jfc2hhcmVkX2luZm8gKnNoaW5mbyA9DQo+IHhk
cF9nZXRfc2hhcmVkX2luZm9fZnJvbV9idWZmKHhkcF9idWZmKTsNCj4gPiAgCWludCBuID0gMDsN
Cj4gPg0KPiA+ICAJZm9yICg7IHJ4X3JpbmdfZmlyc3QgIT0gcnhfcmluZ19sYXN0Ow0KPiA+ICAJ
ICAgICBuKyssIGVuZXRjX2Jkcl9pZHhfaW5jKHJ4X3JpbmcsICZyeF9yaW5nX2ZpcnN0KSkgew0K
PiA+ICAJCXN0cnVjdCBlbmV0Y19yeF9zd2JkICpyeF9zd2JkID0gJnJ4X3JpbmctDQo+ID5yeF9z
d2JkW3J4X3JpbmdfZmlyc3RdOw0KPiA+ICAJCXN0cnVjdCBlbmV0Y190eF9zd2JkICp0eF9zd2Jk
ID0gJnhkcF90eF9hcnJbbl07DQo+ID4gKwkJdW5zaWduZWQgaW50IHBhZ2Vfb2Zmc2V0LCBsZW47
DQo+ID4NCj4gPiAtCQkvKiBUaGUgQlBGIHByb2dyYW0gbWF5IGhhdmUgd3JpdHRlbiB0byB0aGUg
YnVmZmVyICovDQo+ID4gKwkJaWYgKG4gPT0gMCkgew0KPiA+ICsJCQlwYWdlX29mZnNldCA9IHhk
cF9idWZmLT5kYXRhIC0NCj4gPiArCQkJCSAgICAgIHBhZ2VfYWRkcmVzcyhyeF9zd2JkLT5wYWdl
KTsNCj4gPiArCQkJbGVuID0geGRwX2J1ZmYtPmRhdGFfZW5kIC0geGRwX2J1ZmYtPmRhdGE7DQo+
ID4gKwkJfSBlbHNlIHsNCj4gPiArCQkJc2tiX2ZyYWdfdCAqZnJhZyA9ICZzaGluZm8tPmZyYWdz
W24gLSAxXTsNCj4gPiArDQo+ID4gKwkJCXBhZ2Vfb2Zmc2V0ID0gc2tiX2ZyYWdfb2ZmKGZyYWcp
Ow0KPiA+ICsJCQlsZW4gPSBza2JfZnJhZ19zaXplKGZyYWcpOw0KPiA+ICsJCX0NCj4gPiArDQo+
ID4gKwkJLyogVGhlIEJQRiBwcm9ncmFtIG1heSBoYXZlIHdyaXR0ZW4gdG8gdGhlIGJ1ZmZlciwg
aW5jbHVkaW5nDQo+ID4gKwkJICogdG8gdGhlIGhlYWRyb29tLCB3aGljaCB3YXMgbmV2ZXIgc3lu
Y2VkIGZvciB0aGUgQ1BVLg0KPiA+ICsJCSAqLw0KPiA+ICAJCWRtYV9zeW5jX3NpbmdsZV9yYW5n
ZV9mb3JfZGV2aWNlKHJ4X3JpbmctPmRldiwgcnhfc3diZC0NCj4gPmRtYSwNCj4gPiAtCQkJCQkJ
IHJ4X3N3YmQtPnBhZ2Vfb2Zmc2V0LA0KPiA+IC0JCQkJCQkgcnhfc3diZC0+bGVuLCByeF9zd2Jk
LT5kaXIpOw0KPiA+ICsJCQkJCQkgcGFnZV9vZmZzZXQsIGxlbiwNCj4gPiArCQkJCQkJIHJ4X3N3
YmQtPmRpcik7DQo+ID4NCj4gPiAgCQkvKiBObyBuZWVkIHRvIGRtYV9tYXAsIHdlIGFscmVhZHkg
aGF2ZQ0KPiBETUFfQklESVJFQ1RJT05BTCAqLw0KPiA+ICAJCXR4X3N3YmQtPmRtYSA9IHJ4X3N3
YmQtPmRtYTsNCj4gPiAgCQl0eF9zd2JkLT5kaXIgPSByeF9zd2JkLT5kaXI7DQo+ID4gIAkJdHhf
c3diZC0+cGFnZSA9IHJ4X3N3YmQtPnBhZ2U7DQo+ID4gLQkJdHhfc3diZC0+cGFnZV9vZmZzZXQg
PSByeF9zd2JkLT5wYWdlX29mZnNldDsNCj4gPiAtCQl0eF9zd2JkLT5sZW4gPSByeF9zd2JkLT5s
ZW47DQo+ID4gKwkJdHhfc3diZC0+cGFnZV9vZmZzZXQgPSBwYWdlX29mZnNldDsNCj4gPiArCQl0
eF9zd2JkLT5sZW4gPSBsZW47DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gQ2FuIHRoaXMg
ZW5xdWV1ZSB1bnBhZGRlZCBzaG9ydCBmcmFtZXMgZG93biB0byBFVEhfSExFTiBpbnRvIHRoZQ0K
PiBoYXJkd2FyZQ0KPiBUWCByaW5nPw0KPiANCj4gQW4gWERQIHByb2dyYW0gdGhhdCB0cmltcyBh
IHBhY2tldCBkb3duIHRvIEVUSF9ITEVOIHdpdGgNCj4gYnBmX3hkcF9hZGp1c3RfaGVhZCgpIGFu
ZCByZXR1cm5zIFhEUF9UWCBub3cgY2F1c2VzIGVuZXRjX3hkcF90eCgpIC0+DQo+IGVuZXRjX3hk
cF9tYXBfdHhfYnVmZigpIHRvIHdyaXRlIHRoZSB1bnZhbGlkYXRlZCBzaG9ydCBidWZfbGVuIGFu
ZCBmcm1fbGVuDQo+IGRpcmVjdGx5IGludG8gdGhlIFRYIGRlc2NyaXB0b3Igd2l0aG91dCBtaW5p
bXVtLWxlbmd0aCBjaGVja3Mgb3IgcGFkZGluZy4NCj4gDQo+IFRoZSBjb21taXQgbWVzc2FnZSBk
ZWZlcnMgc2hvcnQtZnJhbWUgaGFuZGxpbmcgdG8gYSBzZXBhcmF0ZSBwYXRjaCwgYnV0IG5vDQo+
IGZvbGxvdy11cCBmaXggaXMgaW5jbHVkZWQgaW4gdGhpcyBzZXJpZXMgd2hpbGUgdGhlIHBhdGNo
IGNhcnJpZXMNCj4gRml4ZXM6IDdlZDJiYzgwMDc0ZSAoIm5ldDogZW5ldGM6IGFkZCBzdXBwb3J0
IGZvciBYRFBfVFgiKS4gIFNob3VsZA0KPiBzaG9ydC1mcmFtZSB2YWxpZGF0aW9uIG9yIHBhZGRp
bmcgYmUgYWRkZWQgaGVyZSBvciBpbiB0aGUgc2FtZSBzZXJpZXM/DQo+IA0KDQpWbGFkaW1pciBo
YXMgYW5vdGhlciBzZXJpZXMgdG8gZml4IHRoaXMgaXNzdWUgaW4gYm90aCBYRFAgcGF0aCBhbmQg
bm9ybWFsDQpwYXRoLiBUaGlzIGlzc3VlIHdpbGwgbm90IGJlIGFkZHJlc3NlcyBpbiB0aGlzIHNl
cmllcywgc28gcGxlYXNlIGlnbm9yZSBpdC4NClRoYW5rcy4NCg0K
