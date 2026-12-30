Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798618954;
	b=NWuvbT77RA+Z/yJpYisvE03rXYgZ5xqmgs6aCvXj7fjsfaK1ceAadJnORroltND7SiMw
	 dXO0oUSSsAXDU9EtzvX2rdxeUSEggeeoDPVkXy63OoE43xxi1gxOPdrRrlFWim6bza+7a
	 oXi5qSL+NjNc9jMIUKJWzsiL39fHOimqf/ZxCLp/tEa7ljK6WKYBnNS15mqYnmtgQin3N
	 kALiI4Xl2S/4dNKcxXEq6BlvBgk55j8Yvo/Qm1cve26yQ75rJ99zP8dIVRVRBlyDckXhI
	 fpr6IJnvWk+UlrB81BD/49nbXc098K/9N0gjinp+iM4EuCRCQanlo2PhD9ER0c+D7Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618954;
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
	bh=ZQybVIxDzE5xgQsa0MHAZW+6JlS5JNFNB6fApesr6Js=;
	b=x7lZU5E9EN4lQmkLBPPmRpfcbXEy1RZvkqrnrkYpsbXPaAf3GRU/i3gBG4F4ycRdzg8D
	 Rt0xO6coKBudrLEiXQOSOcoBRuiExcd9Gv190+FzmylBORddjhTXH+DrCK4okLMpHidB7
	 ihaDFRaXxzlZMiSifA9zoiROBavzEkRioz0xMlGjmbzbsfYWfByH1rUCRM31FyhckvCr2
	 FgcqZV6ftLGVx7NyHib732U/i/c2455KkkfcNjWwFOAqEocDP52me9wT8jI1vn+u2chqX
	 Mz6xW0m70jcHWomxdbinVuXqZYR0dL/Uf8PP8Z5JsSav2CRUd+WoFFcKnJu/LosFF4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Rr5FSaG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.14
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011014.outbound.protection.outlook.com [52.101.65.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EB6606A335;
	Wed, 30 Dec 2026 08:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EB6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Rr5FSaG6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=up9RddfYYlQc9+ei4pj/US7+a8WMs72Be1t4x3FalRJv24oylL3Dm+eM24Jtv5v8hqdrCFL52lN2c6RldrwSW5yhBakZ3GDA/L3dDSAmY88UpliMv7WyF75L0UVD+kE0/0y00QERquKLBqJkHXmuyJEwKTjY5Pv9tVwtRf34wpJ9ooONSl4O4x6NfP53v55IT7WM2BFXQ1mriWHUBaGNFdHDVGsISROOXdcYDSbK7kInpGr1HxIg802AF2xPK8oktUIUPuZr+4tWEVF5bh0hWP2fHmE/amOMZsbwmx1MJge5I5PcclbcTenzga3bf+D4ZWYfgTaxOGsRM/Oqd0B5Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZQybVIxDzE5xgQsa0MHAZW+6JlS5JNFNB6fApesr6Js=;
 b=bgC7FqFRajjY38BruksE0GCyKXAptsl58VFgJMYFxTZbVP1V5hlrsZpE8YKNL2rpBsuq+ab5xJwvKb0c0fiNaCA6vjhAYA2ttDguKewHaqBsPc97kFZvjq3pM+IBlIgKu3J3aI7SkpSYiCzSXmE2iuC7WQ/LOUAB0OfM2G4lekwqB5u6RibpvNmIUzIBzZ9gnTa4C9yvyWmmOzENjORWMbw9Din+jWceGMTl8QX7y6PaVilWuiCvqQ3EHomvDL7GbrkLB5z+z/t0AMQ4lYVowXP4AzWMw5X7yO7lCwApwBPqcTo/ww6nDajCZpBrNJRkZdJv6RVZPC5hojtVNUECqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZQybVIxDzE5xgQsa0MHAZW+6JlS5JNFNB6fApesr6Js=;
 b=Rr5FSaG6is2amW8dLp1LWOxNw3VgL9avguOaZYFCNyUv4o8gku2rYm8k/pwv7d/aDTSnEvNzAOdxCzNxI0YE3Cf2IuBdXLiQ4sHsQvNJY0GYxHyNlNJla8gs6+hjPHZ+feC2cm8m4gFYi6wOaKAxb4vYdsugyseQsKf7j0krlJ/n+E5reIvpDvkVRBEWxWHJWCRq43llbXkCbzdgPdGTagZ/1VbTdNJV7r9NiZuJUckLbQ48x/i4oXLSDMVXUtee32zDWRoNfy2dRblEUiUPQEuhpBpIltRtWMiOUT4Y1T3z1ZZ2F3CKJHVKbYcgIx4V3ThvjGP3AW9jgXQVmS4Kug==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by PA4PR04MB8030.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 08:22:29 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 08:22:29 +0000
From: "Wei Fang (OSS)" <wei.fang@oss.nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, "Frank.Li@kernel.org" <Frank.Li@kernel.org>, Vladimir
 Oltean <vladimir.oltean@nxp.com>, Networking <netdev@vger.kernel.org>
Subject: RE: [PATCH net 02/11] net: enetc: consistently track dropped frames
 in enetc_xdp_xmit()
Thread-Topic: [PATCH net 02/11] net: enetc: consistently track dropped frames
 in enetc_xdp_xmit()
Thread-Index: AQHdlzenpjMj9QNZFECV/0Rmlx2+xLd0032AgABr4cA=
Date: Wed, 30 Dec 2026 08:22:29 +0000
Message-ID:
 <AS4PR04MB9338751B71B979E5B4382F8B8820A@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <20261229020022.2017011-3-wei.fang@oss.nxp.com>
 <sashiko-outbox-292235@kernel.org>
In-Reply-To: <sashiko-outbox-292235@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|PA4PR04MB8030:EE_
x-ms-publictraffictype: Email
client-request-id: fbd09630-956f-4046-8ae9-4df3eaa5b824
request-id: 87bb8700-17b3-411b-f33c-08df664e0b51
x-ms-office365-filtering-correlation-id: 87bb8700-17b3-411b-f33c-08df664e0b51
x-ms-exchange-sharedmailbox-routingagent-processed: True
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|19092799006|366016|23010399003|1800799024|11063799006|4143699003|56012099006|6133799003|38070700021|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 ok0fR1KbRu15sxcW6xc4L9iDw9PG8QEPCPk2CZpPo6lLW0KnTLYeMrbdENNA3CfrPZIVzwnNudkUkaepcBiXJNhBFTX4Q6/BiEZ68WTCzqLwgPlwrz1moCEa9LIQPY5pMhgKQt51VUStYp1j+0yQC0ooeUNAyD+jmzNOiRMMgBLvUv7a+CtI/9EdyLyEVCsJho/QN/1UknklJSmAIwHrrUM5IaPZMO83nWW4CoMUcUSbAxqZIX16Jb+5kIneuomEdWLVzvEHoxuGaQLS8Fja6t654mPDoFG6GuoQ6R182NZi1rDmc3JQ2r68iNsIj0SylLA+i8RDmCH0MoqOu1BuibySBqQT2XvhKfwN+PjU6X4sG3SbVwvhqr1LBPCPJ9OIudx1hP+a4jwgxZ06ecXdpF0XcC5C02GMFcf0pUoTL9WpFWZRX5Wyqh2fRl4B5KRfAhT3xdyStFFCtYi2BuydtT1t8XJVkYeoeNx40+MNI3So4tmSQVg99X/JP/9EW5eSwvE89AudUY8yCDuz42KnWMxzTCaOz4c9DihKOW0hEAg/K9sIhqx0qZ76OceT/hBSc3rr6tRkdt9cU6MeQBLNDXNeLWKKs5+r7oHmXRRRgihJ+uXq4/L8GOlZJnK1GMl/V3pufFbKRWx9pXuC7+R8F5hZqt10Wqb8XoYriS9TC4d8j6fMuXPzxoyVCtnjY/42UtHw9Jb9Ehl8R2VQOjnyvQ==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(6133799003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ejRFWSt4VXdCcmk1Zis0SWh1MEN4MjhHd3NLd2VPYkEyK1BERlczaytmcnBz?=
 =?utf-8?B?ZW90Y1Q4c3BTMTlwQ1lsMFpKNU80YmtIWEIzUU13UmxlNVBWTHd5MENkOEVr?=
 =?utf-8?B?ZjVQa05yb3hPRjNnWk1oY0dPTG1nNDBjR0plS2R2RC9BQ01KeDNSRTNtM0g5?=
 =?utf-8?B?bmFNZFRBL2NLVkVqbDN6Znl3M3RlZFRYZzdBbjFnSUZjZWxhVktXRHFQWUZM?=
 =?utf-8?B?UnQ0K3lvVVg5MHVPcG04SlVVeWsybU9GbHV5eFAvR1JhcDlqdkZRUjFQUm80?=
 =?utf-8?B?ZFU3SFR6WStXQk9xdFZRWDk3MUlDTjlNQTNlVGdzTmpxNTBFdUtpbUg1MFpo?=
 =?utf-8?B?ak5YVWRTYXp6OTkraWdIdUdmTlF3aUZGemQvbm5nYzlWdDlGL0xlbEhDNHV5?=
 =?utf-8?B?NGg5S2ZYR1dBUStqUEFhSlczZGZ0V1NCZjhjUjRJdnd2M1hVc2NmUE9BMTQr?=
 =?utf-8?B?b1VmNHlmQnVFNFBHTzQ1cTNBTGg5Z3Vab1hNVmp6ejIxYlpsNHJ0U05sakV4?=
 =?utf-8?B?Q0oyQlpkcFI1ZDUzeXMxbXdCWVhMeFU2Zkd3QU02b25Lejl0SGJsRGxBbnIv?=
 =?utf-8?B?MzJtV3FJYWRWTjhPWUI3c1ZMYkJYWGtOenhKd3B1Sys5a0FzK1hrWEpkWDJ1?=
 =?utf-8?B?VCtTRU43MW9PYXFxV0RjSUlvR1pyY3BxRHJiOGtncWJZSXZGb0JEUmhIZDNt?=
 =?utf-8?B?aHBZWGRhR1JyRmtzNmxONUluUVl6VHYxTURGVTZDNUFOcDVTSjR6RWorZUdk?=
 =?utf-8?B?TFBnQWxYYlp4dnFCL0hIbzRqRVJ5Wis3aTVDRzNBanNVdkNkR3VHRlpDeU9m?=
 =?utf-8?B?amJFbEVtMVhqYkdjMnlyVVFob0tDU3NNN0V5UnNYTm9UWUtHSnkzOUt1UEF3?=
 =?utf-8?B?Z2p4dFNsUytjclljNWEralZ1VC9hMGZyU2YxS1JIaDlZa3dSTW8zYXIzais2?=
 =?utf-8?B?eENuYXExZjRieVBFUjg4NU53S3I3ME1lV2lBME1jOEdiZFh3bUNXMWZ1anAx?=
 =?utf-8?B?UmxPaC9sS21FQ3Z6cVl0YWhvS2kyQy9yNFpzVTMrN0ZOcDZORkFsOTNISTU1?=
 =?utf-8?B?engyYjFrNk9qeHdaV3RpQUZucGlzMlRKY29VVU14SVltQTlLVzc1eWwzdDlQ?=
 =?utf-8?B?eCt4b1dyUzdnQjE2WHVzK0F3U1EwZkhQUHZ6L0dSR01kQmtJTWZZeWk2T1o1?=
 =?utf-8?B?SVNsc3ArdUpzcklNWTIxczRzQzlBcnVhb3hJbDhqZ25tYXJOczB5TytUTHZN?=
 =?utf-8?B?NVQ3ZnYyd0Era2FOakhmQVRKamo4K1JlYmlHV2xGYkdaNUlzL1c4a3lveURN?=
 =?utf-8?B?RVJPZWJqNDI4WlEzckNMbS9mTmZHYVRBMGd3VGhzdDU1cndRVzd5NTRGeTEz?=
 =?utf-8?B?cWQ0TDdidWFDV2lGZHVURFNoMWxDYnZTM2pwb2NqUkoyWngrUGdoZElzN3R3?=
 =?utf-8?B?ZTJreUhYb01GUUx1YW4rdExHaGF0NmJuV2QxZG1FRnREUUV2cHp3dUowVUty?=
 =?utf-8?B?WFlISUpWY2lsR29Ed0ZnTFVJbVkvTUE3cjBxREN1c3UweGsybk1GVityTFRn?=
 =?utf-8?B?bWJZMG9QVG1FZW8zL0Nhdi9KRTg1MlhhcThEbHc0Qi94bUkwS0VQS2R3Tjhq?=
 =?utf-8?B?NlZnUTBYRlN1RFJVN2E4OTJncVNHUTdKM1QvYlVHMkRVVU1nU1dXeUxtamp5?=
 =?utf-8?B?bVc5bjNGdjVqWXBORVA1cVA5MGxKTWljNWVaYVEvNk1JY2dmMVlnUjJSRllD?=
 =?utf-8?B?VnY1Z1FsRVM4bUQ4cFVMSlphTUIrV0UvaFBNMWdSYVI5N0w0Z0hxQlhiSk5K?=
 =?utf-8?B?TEd0REF4eVkxRjZBOGhCMHh5K0dhV2JXdHlFYzZxdlNkUnNIUzdJWFM3N2wv?=
 =?utf-8?B?K3RmOEVWTi9mTzk5c2todlluZXNlYWJ4WGN1ZGs1UVZVbWFSZ2w4Ni85VVNP?=
 =?utf-8?B?VmNvOUdyUUFCVmhaOEJRbTY5NTB6RUV1Yys2dS9DcU5HaE5BMHBBWHN1alJW?=
 =?utf-8?B?K0tibVdkTm91TjFPSDJ4MVZQYjVFNDJyQkpnc3RZRUFZcGtwR09lbFZZVnM2?=
 =?utf-8?B?R1ZGMEhLTlpMOUpTaXB1YWYwaVJOdVU2cllhRHF2N2ZBSmZva2RPTnZQVXp6?=
 =?utf-8?B?YTlqRmNtSHJGSzBYNEpQTFhDNUg2L1U4YUpiOWlja3cvaU1ZOUMyQUtkSHlR?=
 =?utf-8?B?empFSlpHc3dEM1lpekFicHB1bHU5b2NrbUR2bldIQlA1emJtMU1WcUJEd3RV?=
 =?utf-8?B?VGFaanNjTGpxVE1IK2U4cjhkYndUUzNFZ1pPcW81aUFqVXkvZU1QQVhzbDBO?=
 =?utf-8?Q?wts46H+GYjRRD1hXDV?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 87bb8700-17b3-411b-f33c-08df664e0b51
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 08:22:29.2763
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bqaTc6iI+WjIEALoF7OxkJ075val6SNubNO0jhkNgidEC0pn0df78L1cHKJzhHuE1brtJBHc2rMG3+EasoRE6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB8030

PiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9mcmVlc2NhbGUvZW5ldGMvZW5l
dGMuYw0KPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9lbmV0Yy9lbmV0Yy5jDQo+
ID4gaW5kZXggZDNmOTdjNWQ2ODg3Yy4uYzZiNjU0Y2EyZmY0YyAxMDA2NDQNCj4gPiAtLS0gYS9k
cml2ZXJzL25ldC9ldGhlcm5ldC9mcmVlc2NhbGUvZW5ldGMvZW5ldGMuYw0KPiA+ICsrKyBiL2Ry
aXZlcnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9lbmV0Yy9lbmV0Yy5jDQo+ID4gQEAgLTE4NzMs
MTUgKzE4NzMsMTggQEAgaW50IGVuZXRjX3hkcF94bWl0KHN0cnVjdCBuZXRfZGV2aWNlICpuZGV2
LA0KPiBpbnQgbnVtX2ZyYW1lcywNCj4gPiAgCXN0cnVjdCBlbmV0Y19iZHIgKnR4X3Jpbmc7DQo+
ID4gIAlpbnQgeGRwX3R4X2JkX2NudCwgaSwgazsNCj4gPiAgCWludCB4ZHBfdHhfZnJtX2NudCA9
IDA7DQo+ID4gKwlpbnQgZXJyID0gMDsNCj4gPiArDQo+ID4gKwl0eF9yaW5nID0gcHJpdi0+eGRw
X3R4X3Jpbmdbc21wX3Byb2Nlc3Nvcl9pZCgpXTsNCj4gPg0KPiA+ICAJaWYgKHVubGlrZWx5KHRl
c3RfYml0KEVORVRDX1RYX0RPV04sICZwcml2LT5mbGFncykgfHwNCj4gPiAtCQkgICAgICFuZXRp
Zl9jYXJyaWVyX29rKG5kZXYpKSkNCj4gPiAtCQlyZXR1cm4gLUVORVRET1dOOw0KPiA+ICsJCSAg
ICAgIW5ldGlmX2NhcnJpZXJfb2sobmRldikpKSB7DQo+ID4gKwkJZXJyID0gLUVORVRET1dOOw0K
PiA+ICsJCWdvdG8gb3V0Ow0KPiA+ICsJfQ0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiBAQCAtMTkx
MiwxMSArMTkxNCwxNSBAQCBpbnQgZW5ldGNfeGRwX3htaXQoc3RydWN0IG5ldF9kZXZpY2UgKm5k
ZXYsDQo+IGludCBudW1fZnJhbWVzLA0KPiA+ICAJaWYgKHVubGlrZWx5KChmbGFncyAmIFhEUF9Y
TUlUX0ZMVVNIKSB8fCBrICE9IHhkcF90eF9mcm1fY250KSkNCj4gPiAgCQllbmV0Y191cGRhdGVf
dHhfcmluZ190YWlsKHR4X3JpbmcpOw0KPiANCj4gW1NldmVyaXR5OiBIaWdoXQ0KPiBUaGlzIHBy
b2JsZW0gd2Fzbid0IGludHJvZHVjZWQgYnkgdGhpcyBwYXRjaCwgYnV0IGlzIHRoZSBmYWxsYmFj
ayBmbHVzaA0KPiBjaGVjayBbMV0gayAhPSB4ZHBfdHhfZnJtX2NudCBhbHdheXMgZmFsc2U/DQoN
ClllcywgdGhpcyBpc3N1ZSBoYXMgYmVlbiBhZGRyZXNzZWQgaW4gcGF0Y2ggNg0KIm5ldDogZW5l
dGM6IGVuc3VyZSBlbmV0Y194ZHBfeG1pdCgpIGNhbGxzIGVuZXRjX3VwZGF0ZV90eF9yaW5nX3Rh
aWwoKSIuDQoNCj4gDQo+IEluIHRoZSBsb29wIGFib3ZlLCBrIGFuZCB4ZHBfdHhfZnJtX2NudCBh
ZHZhbmNlIGluIGxvY2tzdGVwIGFuZCBhbnkNCj4gZmFpbHVyZSBleGl0cyB2aWEgYnJlYWsgYmVm
b3JlIHhkcF90eF9mcm1fY250KyssIHNvIGsgPT0geGRwX3R4X2ZybV9jbnQNCj4gYWx3YXlzIGhv
bGRzIG9uIGV4aXQuICBXaGVuIGEgYmF0Y2ggZmFpbHMgcGFydHdheSB0aHJvdWdoIHdpdGhvdXQN
Cj4gWERQX1hNSVRfRkxVU0ggc2V0LCBhbHJlYWR5LWVucXVldWVkIGZyYW1lcyBhcmUgbmV2ZXIg
Zmx1c2hlZCB0byB0aGUNCj4gaGFyZHdhcmUgVFggcmluZywgbGVhdmluZyB0aG9zZSB4ZHBfZnJh
bWUgYnVmZmVycyBsZWFrZWQuICBDaGVja2luZw0KPiBudW1fZnJhbWVzICE9IHhkcF90eF9mcm1f
Y250IGluc3RlYWQgd291bGQgZmx1c2ggdGhlIHBhcnRpYWwgYmF0Y2guDQo+IA0KPiA+DQo+ID4g
LQl0eF9yaW5nLT5zdGF0cy54ZHBfdHggKz0geGRwX3R4X2ZybV9jbnQ7DQo+ID4gLQ0KPiA+ICAJ
ZW5ldGNfdW5sb2NrX21kaW8oKTsNCj4gPg0KPiA+IC0JcmV0dXJuIHhkcF90eF9mcm1fY250Ow0K
PiA+ICtvdXQ6DQo+ID4gKwlhdG9taWNfbG9uZ19hZGQoeGRwX3R4X2ZybV9jbnQsICZ0eF9yaW5n
LT5zdGF0cy54ZHBfdHgpOw0KPiA+ICsJaWYgKHVubGlrZWx5KG51bV9mcmFtZXMgPiB4ZHBfdHhf
ZnJtX2NudCkpDQo+ID4gKwkJYXRvbWljX2xvbmdfYWRkKG51bV9mcmFtZXMgLSB4ZHBfdHhfZnJt
X2NudCwNCj4gPiArCQkJCSZ0eF9yaW5nLT5zdGF0cy54ZHBfdHhfZHJvcHMpOw0KPiA+ICsNCj4g
PiArCXJldHVybiBlcnIgPzogeGRwX3R4X2ZybV9jbnQ7DQo+ID4gIH0NCj4gDQo+IFtTZXZlcml0
eTogTG93XQ0KPiBDYW4gYXRvbWljX2xvbmdfYWRkKHhkcF90eF9mcm1fY250LCAmdHhfcmluZy0+
c3RhdHMueGRwX3R4KSBiZSBza2lwcGVkDQo+IHdoZW4geGRwX3R4X2ZybV9jbnQgaXMgemVybz8N
Cj4gDQo+IE9uIC1FTkVURE9XTiBvciB3aGVuIHRoZSBmaXJzdCBmcmFtZSBpbiBhIGJhdGNoIGZh
aWxzLCB0aGlzIGlzc3VlcyBhbg0KPiB1bm5lY2Vzc2FyeSBoYXJkd2FyZSBhdG9taWMgUk1XIGFk
ZGluZyB6ZXJvIHJpZ2h0IGJlZm9yZSB0aGUgYXRvbWljIGFkZA0KPiB0byB4ZHBfdHhfZHJvcHMu
ICBHdWFyZGluZyBpdCB3aXRoIGlmIChsaWtlbHkoeGRwX3R4X2ZybV9jbnQpKSBhdm9pZHMNCj4g
dGhlIGV4dHJhIGF0b21pYyBvcGVyYXRpb24gYW5kIG1hdGNoZXMgZW5ldGNfY2xlYW5fcnhfcmlu
Z194ZHAoKS4NCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gQEAgLTIxMjksNyArMjEzNSw3IEBAIHN0
YXRpYyBpbnQgZW5ldGNfY2xlYW5fcnhfcmluZ194ZHAoc3RydWN0DQo+IGVuZXRjX2JkciAqcnhf
cmluZywNCj4gPiAgCQkJdHhfcmluZyA9IHByaXYtPnhkcF90eF9yaW5nW3J4X3JpbmctPmluZGV4
XTsNCj4gPiAgCQkJaWYgKHVubGlrZWx5KHRlc3RfYml0KEVORVRDX1RYX0RPV04sICZwcml2LT5m
bGFncykpKQ0KPiB7DQo+ID4gIAkJCQllbmV0Y194ZHBfZHJvcChyeF9yaW5nLCBvcmlnX2ksIGkp
Ow0KPiA+IC0JCQkJdHhfcmluZy0+c3RhdHMueGRwX3R4X2Ryb3BzKys7DQo+ID4gKwkJCQlhdG9t
aWNfbG9uZ19pbmMoJnR4X3JpbmctDQo+ID5zdGF0cy54ZHBfdHhfZHJvcHMpOw0KPiA+ICAJCQkJ
YnJlYWs7DQo+ID4gIAkJCX0NCj4gPg0KPiA+IEBAIC0yMTM5LDkgKzIxNDUsOCBAQCBzdGF0aWMg
aW50IGVuZXRjX2NsZWFuX3J4X3JpbmdfeGRwKHN0cnVjdA0KPiBlbmV0Y19iZHIgKnJ4X3Jpbmcs
DQo+ID4NCj4gPiAgCQkJaWYgKCFlbmV0Y194ZHBfdHgodHhfcmluZywgeGRwX3R4X2FyciwgeGRw
X3R4X2JkX2NudCkpDQo+IHsNCj4gPiAgCQkJCWVuZXRjX3hkcF9kcm9wKHJ4X3JpbmcsIG9yaWdf
aSwgaSk7DQo+ID4gLQkJCQl0eF9yaW5nLT5zdGF0cy54ZHBfdHhfZHJvcHMrKzsNCj4gPiArCQkJ
CWF0b21pY19sb25nX2luYygmdHhfcmluZy0NCj4gPnN0YXRzLnhkcF90eF9kcm9wcyk7DQo+ID4g
IAkJCX0gZWxzZSB7DQo+ID4gLQkJCQl0eF9yaW5nLT5zdGF0cy54ZHBfdHgrKzsNCj4gPiAgCQkJ
CXJ4X3JpbmctPnhkcC54ZHBfdHhfaW5fZmxpZ2h0ICs9DQo+IHhkcF90eF9iZF9jbnQ7DQo+ID4g
IAkJCQl4ZHBfdHhfZnJtX2NudCsrOw0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IERvZXMg
Y2FsbGluZyBhdG9taWNfbG9uZ19pbmMoJnR4X3JpbmctPnN0YXRzLnhkcF90eF9kcm9wcykgaW5z
aWRlIHRoZQ0KPiBOQVBJIFJYIGxvb3AgYWRkIHVubmVjZXNzYXJ5IGF0b21pYyBvdmVyaGVhZCB1
bmRlciBjb25nZXN0aW9uPw0KPiANCj4gV2hlbiB0aGUgWERQIFRYIHJpbmcgaXMgZnVsbCwgZW5l
dGNfY2xlYW5fcnhfcmluZ194ZHAoKSBjYW4gZXhlY3V0ZSB1cA0KPiB0byBidWRnZXQgKDY0KSBo
YXJkd2FyZSBhdG9taWMgUk1XcyBwZXIgcG9sbCBvbiB0aGUgc2FtZSBjYWNoZWxpbmUgYXMNCj4g
c3RhdHMueGRwX3R4LCBzdGF0cy5wYWNrZXRzLCBhbmQgc3RhdHMuYnl0ZXMsIGFtcGxpZnlpbmcg
Y29udGVudGlvbiB3aXRoDQo+IFRYIGNvbXBsZXRpb24gYW5kIGNvbmN1cnJlbnQgZW5ldGNfeGRw
X3htaXQoKS4gIEFjY3VtdWxhdGluZyBkcm9wcyBpbiBhDQo+IGxvY2FsIGNvdW50ZXIgYW5kIHVw
ZGF0aW5nIHN0YXRzLnhkcF90eF9kcm9wcyBvbmNlIGFmdGVyIHRoZSBsb29wLCBhcyBpcw0KPiBk
b25lIGZvciB4ZHBfdHgsIGF2b2lkcyBwZXItZnJhbWUgYXRvbWljcy4NCg0KT2theSwgd2lsbCB1
c2UgYSBsb2NhbCBjb3VudGVyIHRvIGltcHJvdmUgdGhlIHhkcF90eF9kcm9wcyBzdGF0aXN0aWNz
Lg0KDQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhl
cm5ldC9mcmVlc2NhbGUvZW5ldGMvZW5ldGNfZXRodG9vbC5jDQo+IGIvZHJpdmVycy9uZXQvZXRo
ZXJuZXQvZnJlZXNjYWxlL2VuZXRjL2VuZXRjX2V0aHRvb2wuYw0KPiA+IGluZGV4IGU5ZDM4NWZk
MDkyOTQuLjBiMjZhZGU4YmE4MGEgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJu
ZXQvZnJlZXNjYWxlL2VuZXRjL2VuZXRjX2V0aHRvb2wuYw0KPiA+ICsrKyBiL2RyaXZlcnMvbmV0
L2V0aGVybmV0L2ZyZWVzY2FsZS9lbmV0Yy9lbmV0Y19ldGh0b29sLmMNCj4gPiBAQCAtNDA3LDgg
KzQwNyw4IEBAIHN0YXRpYyB2b2lkIGVuZXRjX2dldF9ldGh0b29sX3N0YXRzKHN0cnVjdA0KPiBu
ZXRfZGV2aWNlICpuZGV2LA0KPiA+DQo+ID4gIAlmb3IgKGkgPSAwOyBpIDwgcHJpdi0+bnVtX3R4
X3JpbmdzOyBpKyspIHsNCj4gPiAgCQlkYXRhW28rK10gPSBwcml2LT50eF9yaW5nW2ldLT5zdGF0
cy5wYWNrZXRzOw0KPiA+IC0JCWRhdGFbbysrXSA9IHByaXYtPnR4X3JpbmdbaV0tPnN0YXRzLnhk
cF90eDsNCj4gPiAtCQlkYXRhW28rK10gPSBwcml2LT50eF9yaW5nW2ldLT5zdGF0cy54ZHBfdHhf
ZHJvcHM7DQo+ID4gKwkJZGF0YVtvKytdID0gYXRvbWljX2xvbmdfcmVhZCgmcHJpdi0+dHhfcmlu
Z1tpXS0NCj4gPnN0YXRzLnhkcF90eCk7DQo+ID4gKwkJZGF0YVtvKytdID0gYXRvbWljX2xvbmdf
cmVhZCgmcHJpdi0+dHhfcmluZ1tpXS0NCj4gPnN0YXRzLnhkcF90eF9kcm9wcyk7DQo+ID4gIAkJ
ZGF0YVtvKytdID0gcHJpdi0+dHhfcmluZ1tpXS0+c3RhdHMud2luX2Ryb3A7DQo+ID4gIAl9DQo+
IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gV2lsbCBhc3NpZ25pbmcgYXRvbWljX2xvbmdfcmVhZCgp
IGRpcmVjdGx5IHRvIHU2NCBkYXRhW28rK10gc2lnbi1leHRlbmQNCj4gdGhlc2UgY291bnRlcnMg
b24gMzItYml0IGtlcm5lbHM/DQo+IA0KPiBhdG9taWNfbG9uZ19yZWFkKCkgcmV0dXJucyBhIHNp
Z25lZCBsb25nLCBzbyBvbmNlIHhkcF90eCBvciB4ZHBfdHhfZHJvcHMNCj4gcmVhY2hlcyAyXjMx
IG9uIGEgMzItYml0IGJ1aWxkLCBpbXBsaWNpdCBjb252ZXJzaW9uIHRvIHU2NCBzaWduLWV4dGVu
ZHMNCj4gYml0IDMxIGludG8gdGhlIHVwcGVyIDMyIGJpdHMgKHJlcG9ydGluZyAweGZmZmZmZmZm
ODAwMDAwMDAgaW5zdGVhZCBvZg0KPiAweDAwMDAwMDAwODAwMDAwMDApLiAgQ2FzdGluZyB0byAo
dW5zaWduZWQgbG9uZykgb3IgdXNpbmcgYXRvbWljNjRfdA0KPiBhdm9pZHMgdGhlIHNpZ24gZXh0
ZW5zaW9uLg0KDQpUaGlzIGlzIGZhbHNlIHBvc2l0aXZlOyBhbGwgdGhlIHBsYXRmb3JtcyBhcmUg
QVJNNjQuDQoNCg==
