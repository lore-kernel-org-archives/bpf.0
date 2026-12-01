Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796096687;
	b=oShwrjst+ez6B1CjXhBUwiw8lWiCbN8WSMIptXbEGSeZgtUjYPtdtTdWPsMvXlUBuTOm
	 7Cj4SdUIyzQ7USsm1i/lxmiRFuds+zdf5lE4F+Jf+tsfVHXIQsTq8Dyyzl+u/F3VY3soR
	 Lw89ZFymjGQn5zIXK9g666YaOoG4onWdJe+hKcME4C0PYzE4Qv9rRHtnfw0pH5hsVzJeC
	 o808u5QCP21ZGql3sSBGGhfN/XbwHUmHITgr8wgreCshHFksWR1LEDTVNL7FRlUJANY3n
	 2ZDZ9ciOwZf10fdkhHaRDtN9h5qLjwxX1k2kMBLqKP4KUKTa+TMw6JKZzS28SjUx2eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096687;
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
	bh=81eEEuMrAQ2luCfCNsq88+Ch6jL5PhcNX0cISg7V4vk=;
	b=HhI+iOZ7C6p/eN8b7kXuhXumFp48mf2ShZ1X+aqknMB5Yee8c6ciBp/cMWY39PGN9Xpy
	 8O7GtWgLbkJNlZjTwK0jtmHu7iO5nf7QdmIYRFHf2594hV9i/pRd5t+GUsmKdlTIqKm4f
	 /9cQmOKGOyprvNlgNtobwJGR2bTZlKjw5mBsYxV4r8RbjP1BB24+KpNnGSpuFGZxT1dcI
	 R8owPSCr6nfwgFteXK/C+JOvSUCF2WUYAW/mCbT2CWo2lLDweh16w6Vk4e6rZvaA35m6k
	 3UE2NjLeOzxVRD692sEedHFpx75qyohAg0J/Pg3k7BnUMsmoZS9kw1xmZWPA5BFv/XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=electrifex.com;
	spf=pass smtp.mailfrom=electrifex.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.178
Received: from repost.tmes-in.trendmicro.com (repost.tmes-in.trendmicro.com [3.110.59.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30E7606A32A;
	Tue,  1 Dec 2026 03:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30E7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=electrifex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=electrifex.com
Received: from 52.101.227.73_.trendmicro.com (unknown [172.26.51.191])
	by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 6EE18C00057D;
	Tue, 01 Dec 2026 03:44:38 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1796096670.313000
X-TM-MAIL-UUID: 7d97e774-6682-49dc-9b61-08cdbaee4906
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown [52.101.227.73])
	by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id 4CB23C00042D;
	Tue, 01 Dec 2026 03:44:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ljeMZ30561dalHuO3Z4MRT3U7PRSxjZjJHQp8/WDpDOrGaApphY6SPqGWlhT63M6ZkXDgEQ1mgLUpVORczmb7dJ5lxhwqxepd7JovOK7J2n56OVag10EbMQxcnNb4rQg2hTPZSjDWm9C/pVWACs8kwNz9rEBGc9gT2tM7UubKPYMUsK/3wqFCTQohSdCCM60Kv4PxS4d2gD16opjmkg6cwIZGjkmCBuPLtWyrCFPE3ANlSQnD4ciSFY1YfxxjBIjtDx8LKnPCujloW5C9Etb/H6Y0bSRVdFZ5SIwPlEF9LgcpkjXQFcA6SrnmFWMUPJeDZYSeIWwCHwRs5zy9frbxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=81eEEuMrAQ2luCfCNsq88+Ch6jL5PhcNX0cISg7V4vk=;
 b=rju1zEHzYcIIj482QSswlpXidZjBdRPhfw5pLHJ+qBUAUZ6At/Humm1g1YhBPpBPoZRamRECD65V+smSRXgBTImHaailsGksWLDLOAa+4abZMr8y2WaE7V5pFdfvzFar6UtcXBHgJUq6H3AVZBnrWGguCE9WlffdhIrHTk8tnjhRn1BEp7MOnXBkOrw7ls0pMYb6QXVSJgLlx+mbOycQ7BfJMRbC8pUJ5r8YXcNemtteZ8RfBk+0kxhjHreYLfvGQN4m6IH/7BPn4oinuy5cuWGxkK/omB0e1oHsLYZVkqp74Jde6PMWaS8GwYK+v6zdMFp0NAgdjbp82XXnXTFKmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by MA5PR01MB11264.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:16d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 03:44:28 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 03:44:28 +0000
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"mcoquelin.stm32@gmail.com" <mcoquelin.stm32@gmail.com>,
	"alexandre.torgue@foss.st.com" <alexandre.torgue@foss.st.com>,
	"ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net"
	<daniel@iogearbox.net>, "hawk@kernel.org" <hawk@kernel.org>,
	"john.fastabend@gmail.com" <john.fastabend@gmail.com>, "sdf@fomichev.me"
	<sdf@fomichev.me>, "linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, "rmk+kernel@armlinux.org.uk"
	<rmk+kernel@armlinux.org.uk>, "cfsworks@gmail.com" <cfsworks@gmail.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>, "david.wu@rock-chips.com"
	<david.wu@rock-chips.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH net v2] net: stmmac: retry a failed RX refill from a timer
Thread-Topic: [PATCH net v2] net: stmmac: retry a failed RX refill from a
 timer
Thread-Index: AQHdfKJ+7OmjwsPFEU+KVxDP/L4YsbdEniGAgALwz/0=
Date: Tue, 1 Dec 2026 03:44:27 +0000
Message-ID:
 <MA0PR01MB9217E26BA594F4FEDA772909FD4D2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB92174ED1110DC61766D591C4FD432@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <179593407568.3146.3078773695061553580@kernel.org>
In-Reply-To: <179593407568.3146.3078773695061553580@kernel.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|MA5PR01MB11264:EE_
x-ms-office365-filtering-correlation-id: 7a6ef5c8-87d7-4e80-83fc-08df4f5d6670
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|4143699003|261009223027099003|22082099003|18002099003|38070700021|260925021911599003|10067099003|56012099006|260925022911599003|260925021311599003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021123027099003|261028144727099003;
x-microsoft-antispam-message-info:
 SGeaXghtgApWeTVhHweVi1FaPaPW3bGLgh1xDpyxuXKolI6ggXXpdSR0qJR/1p6A1j96piBLyA2KSSoa2M1EXC6ayjyMS+zEsxZTJfc1bJPwBAawPHkKYgGeLAVC+sFidKCGFSTaClaNAynDAbVVw6FLgt6JrCWlSsgy0v5ApoPiNwvCCdEL5Uyic9FVTuAr8kiJ1Ailbxcw0mwpGzdh6H3AE0pU3Y7gOoOEoUUKryjPNnzKcHucENKSNU+sAV4j3FsqLItNVgNPkF+ZxQvntg5GY+Ewi/HPPNEgiQedreBGmCL0UNtCirmzRSphO+GgV1j53Q4G3Xfxk8Nru2nSHh/+pif85Hl0g5uo7znF2/fyc9uuUesc8nXgaTvX3A9cpD4SMyNsTUoUY02I+ATXWMmDWaxvia6ehTTgoTu1xEaZkJSzE9byadq27VwLGZVes91dTXMK9gDmMRBPqilz1mM3MF8x7cZ55lXGm5hFaqV/eNwtXyjE78pTP5uwzc8KLIp8aseen15ZNguTBBaE1b8RjJe72ZEItuLWioem/MAyNEABraELxzs8qhYdr/WEXnMt9oZB5eo8PGdOhDYd51DyelUNLCJIkMAvCY4fI75W6gSZRCOk8ipq8Z0X5DAlSirJxmRlmOVUhcA2f35EU3jiShcNaMtqZsynBBM0l8c=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(261009223027099003)(22082099003)(18002099003)(38070700021)(260925021911599003)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021123027099003)(261028144727099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?DBc4DXGMdTo44L3nTWLz94rUm2P3wLqIUlPALh0YSQL4k8DSxwCRfQwN2d?=
 =?iso-8859-1?Q?QUGXcf/OjYe6pHjo5SAYgpcNRG+3yyOdmO6MeySCWMy+wnXqYTZ+1+vWrK?=
 =?iso-8859-1?Q?xnTtxW0ycdKen1nPkRJrl4cpVXQYU0G9OKEMhzu4tzfwLMSNrv8hRJXduz?=
 =?iso-8859-1?Q?HwCWFn2VQEV/tZVj4UkKj4Bhs7P8q4efMwLf2fcjfIOT+Prd/3/xTE+n/6?=
 =?iso-8859-1?Q?qpvAslqhbM9rHTDdt8FFxpP/t7Bz+d7mA4poJzZfNxTlbHk3AAdX4s6sJQ?=
 =?iso-8859-1?Q?YFbboRbNxIVEJ/L3cbSX+QBPDJQf4xin23KvQBNUVcMXBcoljNstpPgHCf?=
 =?iso-8859-1?Q?6kBh9javr3ipcYYh2r1WsyRUDu3I90O0eJvEo8PM11WecisMClgUDaIDPC?=
 =?iso-8859-1?Q?t/GH4SKD/hXBt7jGLqEmwYc0RufIWyxwG5l7qExJq3Xwf9TgjNTeYp7gCD?=
 =?iso-8859-1?Q?BjoIHFiiOpV9YP2a8aXle22hHktm9/50pa4RWFu7YEgoSt3VHnbs5IQ6vC?=
 =?iso-8859-1?Q?QFkK6g60A6+DIy/rSHEF8p3rnh4pS91tURuGaIecICJHCAkotmXxjhEMMU?=
 =?iso-8859-1?Q?7xGHcsS48luJL66oJakn6vMGOFhNKM7jR3gZrg2RdRBjefHoZcq/0mDInI?=
 =?iso-8859-1?Q?HAijuZmQ1oJwpqgXMYXOyNHcqvrYQFp5cklrKO1GNHKQGJsfEg4wchCsJm?=
 =?iso-8859-1?Q?wj3UlybS0PGLWhwUlxgsBWvYklY7PnlC27jShJ6yAF7GDzsebWaWcKG1Z6?=
 =?iso-8859-1?Q?9YrlEytZgin1fvr2dyZDqSL6js+9C/A4JjjSVzemYIjkS3/yeUUFV5upbq?=
 =?iso-8859-1?Q?wih3xcKOw07JDPdS+MOoTgdXl2tMWiwUr9CYtLcb5sQaWfmlKojR44i6KP?=
 =?iso-8859-1?Q?lVFOqZGpENIA+nMs4m2LoYbbl8+7tsryZfeXWk5bCyX1PVIWS4lnXBS3Zp?=
 =?iso-8859-1?Q?AEpS4/jIwgwMYU3zBYLOocSHFyoilJraCmJf/XRz5H0IzOcJvGySIVdWEm?=
 =?iso-8859-1?Q?m7AR/heOCX3IKxBSiGeoCkfiB0mAhgVPrkmKyO0DwbLGoyrlYzAPtAx2U6?=
 =?iso-8859-1?Q?TFaUAHfgHGFsOBTw91w9AdFcj+seU5deNUpR4EsJQ9MSaWiKUvfDDny0gM?=
 =?iso-8859-1?Q?yc+9RVyvlNRIbzlPoY1XyR/UbHl2Bdcwykpjtz3oXQet96WGpg4wbcNROF?=
 =?iso-8859-1?Q?1yf4I88cCyUJNtuPp8PmmDPBMonCqC08ZBdghy02YjdEY79Jrq1XCJIE1i?=
 =?iso-8859-1?Q?p/qiFKRe9gETOYlCDiXGTxMjgAJSt5PC0AAGWxk4JD+IxqxMz/9pIu8BG0?=
 =?iso-8859-1?Q?XoruKP9K/Lymk1MXcEvtuCi8X3vdelFY8X8O922KKaWL+dZ91dwHR81kqr?=
 =?iso-8859-1?Q?hFpcbpxehcamtLAM1sJ9LviDEMgBShWAiXvQWo54Z1iCN9bPvT9u8mZRS5?=
 =?iso-8859-1?Q?W0jIIzG6P34e19LHz63tKv28OvFWvshHb38fB7PZhJ6t2Snzpuafr+J9xG?=
 =?iso-8859-1?Q?0yPFRGWSwFGlBLrXGEFXg6zS1imcVzdFGx+1jhok3fYR7/OK3+0Uv+WvUR?=
 =?iso-8859-1?Q?lz0Wxob50a1D5DySySnFZFZjoZRq6aT3ujJS68EZJHuxpeGMMBIahXsD2a?=
 =?iso-8859-1?Q?vjdJ0RdEYO5gJMBtZrSp6JyjSJIQ+JftpCfJIvX3+5pOOPZHPvt2oy7paG?=
 =?iso-8859-1?Q?gJ3DYoAoAyk04STHYwtU1wLEcJ0lsKHdJtmZwmAVz7o4+BKR4BTVRRq6SL?=
 =?iso-8859-1?Q?gXpQT6175VLMbIvSpmUO698Rhon473WEo3BzS0sUMJMQXjx2yT0JYhBWZ3?=
 =?iso-8859-1?Q?Yah+Xt6LVQ/sG/UlKTP34f0B0nP9H1w=3D?=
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
	ZDLG/O2XuOuEvwYs0siOwvqbEj34e2gCbcIdakbLXg995liVi9DuRAtIFD9FvbembRdtJwsHsg5HS/2j6IyBO+gwBqKvz3RnjDGtytS9udFcIT/1TxfGjTrj9GPw/gZvJl9lRpv5ZAJGld69C0joVUDfvvptyK029ZNe0YBwcxHaaSUbmKngxf3KtnLcpmgAWChCuLwxw+FKB+T+1iCXba7Rsxqqls+eV/xp3fGs71L6JJYKmpnd3hc96x8nmBnMbz7HElOnOI60U57/wRxw0Nj3FC8OAWWyb8raULAphnNle6fdB9gbPS0m3iqoKPtyxmck9x+/GkxPVxMbUJRJnw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	wtf2VOE3h844N37PHqpdIs4lIcS5dpCMfB9XOwh14eWWH9sPwGpgq8ANx8VxI56l71LfUlUWvcTiXp+aCQa9QfcNJ79DWHUTfRVKpm5JoDjGUpKhGvpWDCKQBl81z2OW1SWTmPfa1oozfpEGwULDaZZ0N2aCAU5uBA12Siqkg50l7HcegKGQtOtJ0LyVLkfRYHcYbXxBC3HkfVWwcyPTtdGPW6b+iICYO17wkE7gFdzrB7D3CRLv+rLo4Ol/CNvcL12Vai1oic7xN+h8PTcEKbH3CkzzftmwSsHtQjSX+whSX2i/fKB5b3NXvREFTqARikvoXAC8Y8OLQNgdGd55W9a2J3pjcNYS5w5id7s/n0NHW1SeSnqaF6RnDs4gKqcZrbSS7LIPt/r18OQNZquns6lkCgs9A3PoNUnYE2/NK+hzv/9QBfl47lfoad65CchbhDCjL5kLRTZQyuA7IrC7FUeB2/iPDp0NqwQfA10mtcSX7XG1PdzpGEej0bBxytIGOkNMnw//XBpmQ7SHqi2oFbl8h9vFjJ6s/qEW0JZWODw6CDKJwqR5C5k4/QxlTQ94GfBVr3mHX+AG2UaUYlJzicpEfA0M8cvT2Cijse0EUI8=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a6ef5c8-87d7-4e80-83fc-08df4f5d6670
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 03:44:27.9023
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TA1wYaAD7DrGHSuYn55bTt0TiqPm8w9ww9Fn6U94cupm4eSMjl0isC9M4iK5Or5bVCkRlwkUhBA1DXBOHx0jZUp7tWivMy5JMvS4C/BGe38=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA5PR01MB11264
X-TM-AS-ERS: 52.101.227.73-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30354.004
X-TMASE-Result: 10--3.397000-7.000000
X-TMASE-MatchedRID: +f/wAVSGjuixGL7HytXJtA1K5qsKeHnQxjpMWKqKTkNjgOJRMIzNuiNo
	Lk6rZjI8g9bD5a3nXftrQPqCwch548Lotj7n0KJrVj1dhrWbzEAWYOw20Vp+MpWAIXEVYFIFzN9
	0wqYLX9zNX+Mxz+uiV/VQ7cWFSX4hZXWbUd698v+sDg0jvRbnNTj61oDLR3drbCsaHZwqRndjv/
	3ffCic6X6afxxniiJ+EQTOrK4SX2BhObysBV1HxCcOunEIf0eXMtqLW6iaAWoiMrtypJdxpJdTe
	CPNiCA7Lc3xBGRQKWm0XIQ6FFtGKvBowhexpCYwvrWucEQCmTmjg0lrtKMWyvF/bQHlTMo5iZHH
	s5XulrMtAZ+/MnT5VWLK5A5md0r95o4up6otKKxCa7YYdb2MEhEf6L1HTM7skKFwv7um4yHLPEF
	AfQ24NZIIgjxIplCF
X-TMASE-XGENCLOUD: bca1eced-b765-4b08-b4ad-f4ceb6d7b4f7-0-0-200-0
X-TM-Addin-Auth: 5mXmFVY4S15Lf2uMfRcL0eULmCa7oP5veYp/X6luqFAZYBoTBZrVpA6KlvQ
	CNMUk/QmEyA9KqIv3/1OZVnH+A9/+542nXe3pr3GVvp4UJYpPf7nEXokAUEhbNR57f1Ud7W46Nt
	mZYffv/aTFjB532/jxaT7BS1w10fTmz87JhoWTd95d+JePkrs6btCxYsKjZWpKF6T/f8PLCETCG
	n2t5EmnDwmckleRN32qa2xSdFPB3KFilMVbWV03K0bOdiGxhohzplOq7UxwZ3BEtkBSmh7c/l/G
	/z9Ovk24bjcdeJePvWuxs9BmN2kiFSgC8kf7WD8GF5z6SrsapEEAHimbXg==.AO4sdMUjFHfYcT
	/16s1Ajl4sDEHkjC/greqGJe8Xhk817XywZJODwCzNvToh/AcH5qejM6QJT7zjdQ7LkKoUbqH09
	tV/RXTsKgdE1OBhITY2jdMl4lRj53dEtQu172e8Sm8SAFnOxDsI5l2G+lV06Xm74+zOffV75/Ze
	2sUUwiDqyKRIrkjxCnufg//R0IS3Vw+pM01cV/bnA4drSuStWTikvkAK/QIEf8YMhsBeaiheTfh
	13I8nYEEf8GFWz64ASm+o2uM6nx6kXRXILq8kagVzWoSht21SCoBfxltrIMbwbLfkXtsqehnvLP
	I9a7+C5WhxTTDsGCGOrPb9XvTEpA==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 4A74DD8F9C62425DA12D34BA1EDA3F8B

On Sun, 29 Nov 2026 06:34:35 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
> [Severity: High]=0A=
> This isn't a bug introduced by this patch, but the new check here can't=
=0A=
> catch it. On resume, can the RX DMA get descriptors that have no valid=0A=
> buffer address?=0A=
[...]=0A=
> Is a separate fix planned for it?=0A=
=0A=
It is pre-existing. Ding Hui's resume series, still under review, fixes=0A=
it: his v8 3/4 allocates any missing RX pages and rewrites the buffer=0A=
addresses before the DMA restarts.=0A=
=0A=
https://lore.kernel.org/netdev/52672e4d879760b1434a92e12f3c7d5b2287e086.179=
5096430.git.dinghui@lixiang.com/=0A=
=0A=
So I do not plan a separate fix.=0A=
=0A=
> [Severity: High]=0A=
> Can this full-budget return leave the RX DMA interrupt masked for good=0A=
> on the tc block offload path?=0A=
[...]=0A=
> Could the fix be part of this patch?=0A=
> For example, always call napi_schedule(&ch->rx_napi), or arm the refill=
=0A=
> timer, after napi_enable() in stmmac_enable_all_queues() or=0A=
> stmmac_setup_tc_block_cb().=0A=
=0A=
Agreed that it can, and it is also reachable without this patch on=0A=
rings larger than the NAPI weight, where full-budget polls are normal=0A=
under load. On an ADSP-SC598 (dwmac4) with a 6.18-based kernel without=0A=
this patch, ring 512 and a 64-byte UDP flood, 4 of 4 offloaded tc=0A=
flower add/del left RIE masked with RI latched, and no poll ran until=0A=
the board transmitted. With the same flood and no tc changes there was=0A=
no stall.=0A=
=0A=
So v3 will be a two-patch series. 1/2 is a separate fix for the tc=0A=
path: stmmac_enable_all_queues() calls napi_schedule() after=0A=
napi_enable(), so a poll always runs once the queues are enabled again.=0A=
2/2 is this patch, rebased on it.=0A=
=0A=
pw-bot: cr=
