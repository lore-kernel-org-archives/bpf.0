Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333369;
	b=Gzhv2DPMyUXyVc7nj/Yh/q9hwnXcQHQvAUE7Vsw5IWHZOukMEjeutQEs3mTz8hxxMZQN
	 lNJ5ju64RurbOgZ5iP9xZfoYDIpgsFqvvmAQhLvddVnBVtvw2/qV5QwB30YvFjUZW6TYE
	 sC51pcpFKH9j625DafqEk3OMdE0KW8YLdPOMKnsQJRP0sYkXfDEpqBcZrKGTtDM7E66Vn
	 QjF4sRroTsvtpi/2vXU+F5KEJ8jRUsSlto3uCDUaStF5S34dGS8W4MhN128iSqfM5uk1c
	 eId35sPbIHOK+4RgdKXXpfMI3KnhXe8e9tZstnwD0etr8uAmpr7YbC65k9R54Alnpjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333369;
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
	bh=w4mKtovfqQex/cilLf6SRSsY8lFZ1CIPyO3pQvNlbDc=;
	b=gDC+5pAGpauMVAH8jHc557Hf4Z/FAVhuREWPYdpG7XMH+I+Z1CLofKsh9OZu10/gcK43
	 u3CuhGgRO5rTiPCfALZkYgm0tklpj15zex161Av29S4izzhCtYil3VZrEPaVWfONhpS5e
	 WgMK8n8dwgoLEENtbK9mGP3NzPkdKYPRO4Ny1AQmXqWAGhCc6bj7zUBVwMTWMc4ugPm0a
	 VeQx9e2voeXjqeeyVLRXSV8WHWBbtgb6UFUwStswpE8AxuyJ5tMLmmnrsBkztkxtJVOos
	 ijK0wVyoXElqtUE2UKtPVduSA48u+KGvCNf+/m1bRssbHRCFvcmOxsxM2GNk2DJfr0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=electrifex.com;
	spf=pass smtp.mailfrom=electrifex.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.178
Received: from repost.tmes-in.trendmicro.com (repost.tmes-in.trendmicro.com [3.110.59.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CF6606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=electrifex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=electrifex.com
Received: from 40.107.57.86_.trendmicro.com (unknown [172.26.51.191])
	by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 251C3C0000A9;
	Tue, 15 Dec 2026 11:16:06 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1797333342.675000
X-TM-MAIL-UUID: 33db075d-eb60-4b7b-80fe-8132b6f776e1
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown [40.107.57.86])
	by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id A4EA8C00043E;
	Tue, 15 Dec 2026 11:15:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WwudfaQMUXjJVVg0mOy+2JQ5YlhrLZDpTejYhaw+B9UljRyxkJk0/XnBB4Rtmp3CXxQEIx6f4xM6hqL4y9zd1fpm5iHaAhTiz5ZMo18tbSwj+O9OZJ5zCoXbllAEAkLtsOmcFZDvzi7QWw9vwj7hK9vW5CANif0wFSpXddgux/qTjzVmV87DDMloQh6ExqhrNkG1nm1lWhZ1Lgbp5JdZxegAzAgTrJZOrEuaLSk/ZaDgolImoEyEKYu9lLcqJ2eGtw+7f1+CZUKIF5k2R1TKkPS3yF1/Ya9gQz7wwXThauAOt2Zu8MxCOeG9fo0yVOlc7V+ivMk+V3vwhuUOXJdE3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w4mKtovfqQex/cilLf6SRSsY8lFZ1CIPyO3pQvNlbDc=;
 b=Z8uCc4qKriiX40bMcPL+XNqaP0R8+i4GCVv9JBVvZa6onegg7I81oD7OD2TNSXRkidufo7RklzqZQFrK98G5XMpMV7pKKq/n+Ag1W8950AQWgKdYbq7qzQAvZW7yyQ6Wm58roIz68O0WJZXanbAkPED8o14jeKNS1WGvHRc39/lXVAhhhKsQXO7i53d4Yv5V0Apqq/R8Yjrbi9Hu2USENUzUzu0pYLsFwVDnqrjXhpTAHOSiPJjE7L03aT3W18Pf7v7ahcrA4ZjXxIS9OZwCueXZTke2RsvnCtBa+p/L2QC1jmIoEsJEGEwo/oKIHPYoKzRrJbNK6FhpZTROA/NovQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN3PR01MB9808.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:16e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 11:15:40 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:15:40 +0000
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: Willem de Bruijn <willemb@google.com>, "netdev-bot+sashiko@kernel.org"
	<netdev-bot+sashiko@kernel.org>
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
	<david.wu@rock-chips.com>, "lorenzo@kernel.org" <lorenzo@kernel.org>,
	"contact@c127.dev" <contact@c127.dev>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH net v3 2/2] net: stmmac: retry a failed RX refill from a
 timer
Thread-Topic: [PATCH net v3 2/2] net: stmmac: retry a failed RX refill from a
 timer
Thread-Index: AQHdhj8UKiqAqeL5LEqY3FI7pirPrbdW7V+AgAaR3ACAAHzOiQ==
Date: Tue, 15 Dec 2026 11:15:40 +0000
Message-ID:
 <MA0PR01MB9217584D6F4C221A66299790FD5F2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB9217C91E66D2496FAF4A922BFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <179694478159.3148.15097576649671764579@kernel.org>
 <willemb.150920da0d3@google.com>
In-Reply-To: <willemb.150920da0d3@google.com>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN3PR01MB9808:EE_
x-ms-office365-filtering-correlation-id: 44078d73-5ab3-48a8-80c1-08df5a9cc093
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|4143699003|261009223027099003|38070700021|18002099003|22082099003|261028144727099003|56012099006|261026140227099003|261022075727099003|261022105027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 kVQLC3bXJ73JaST8mraOiIP3gEkWrhncR+PGFnANQXANLXlIvcUC9BqMuEjAv5c2vqC5rF1bbbcJ7OABUUz9cBJ19hq4ZK2xpVXJ9vAUTonB4BlVEbagQH7ZNKMoH8ujkC+kW8vTZazW5RR8xJdRQ8TCcjkzQpBWNJ/EYlVkDBA+u4CtIz1l0yzVh9J7WgJzoQpcmQ3FGDvoA+ndBMJWgYTHptT4QrPfBPBzrEnqsV43hD6O6Vf1wvc/eOWODE0S/hMZ3b9xgTB4+pezSrOTYmMHg/T8Z1JhNSf/sprLVf1ExShshApvUHjmnKB0bvSYNeebo03PH7K5TOiBFfcbROSoDKrnXwo3449LukIZ7YtckipcXeR1NuaY62GeJCc3VNyWcvIaeLg17TcIcndUvRzUgmeEXMtyi3L1L3KKrWkAOCd26JWFNpfY2m2F4R0iEuxzTqxOE7cQCKtiKrehdZsfCUNrC3XdS3Hnn1JLXIPCjKcIjxIXA8Xh7vhq/VA4ZHpnubqDuWlKqVHtXTI3VwL2nBFgP+jQMnqOzAqBUrutcsRmsjg3im/Vp8Jkxx21h6X2Y1IY7UKGATlYxEhR9jHWxgb1GG9Q22Cm168LbxVAe2RM52NAMptKlwXaTPkcjqpwbnsGZte3hQQhDT/El1KGoiuqRY5zmHg+V9rUkQY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261028144727099003)(56012099006)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?oGQ+z+IMj3uyQQGai7GQkEdtvzD27God6x/Go5A3c4FwdxoHa2sRalEhjH?=
 =?iso-8859-1?Q?YYLUywFjb7eK/0RM2m6zSBi/Xd8UEVmHrkA6IwXui4sQ9vpZRluGqbXOLa?=
 =?iso-8859-1?Q?NWZ/hEnzdqS8FflxmSQs9+fEUxJLprNv6fXf01LDyVUt9u5v3REj/b5oHI?=
 =?iso-8859-1?Q?Q9PK9LPEoOOvHes7N/gvAA5odQCOKvbUHOjNOO1PMglFB+aIo+0VS6NG3f?=
 =?iso-8859-1?Q?9zKAiVv5uTnArGWCj70WdlSW4ifF28Jn2WsTWBGkOSw+OIumndtczUn/Mc?=
 =?iso-8859-1?Q?3X0YnO3C2jrRAZEyPCWXTo/zEnYCfF9/aG/KrAbq7cbL4bzwTunL9Kw0AL?=
 =?iso-8859-1?Q?hU6GP4U65ne9kwoz2xA7s4doZ/AyPVcpor9+VkkhytJ+baFdJCGyJnDwnD?=
 =?iso-8859-1?Q?aTT5VRxxEnTyT8r40fklJDZqZ6sEZrsP3A58Ub/w96zY8vsoX/y/kQbPLS?=
 =?iso-8859-1?Q?CxtYoLYoYnLKekEgQjdqRqf8QvovzPMQmDyO8GOm1BkMPuGcOJWU3GBhOr?=
 =?iso-8859-1?Q?5TfJRsCqj6FDIiV73A12FFd7ax3cWN7nv7tpwG5YM7S7DhEGSPxCMjK4Hs?=
 =?iso-8859-1?Q?beklxoj4SxUjKSCd5FmU76Vc3SORxo56DqOyaXy9KeIm7a0H/0Iwna+XF+?=
 =?iso-8859-1?Q?IdZ95TL81NOsg04KWNBXzRVNHAj9DSfJ7e7MzH/Pbb9uzFwhx8hq7vR9FM?=
 =?iso-8859-1?Q?uNExaG0v7ZvTZqoiXBzPGb2Cvl71RBubyrg1StEwvIKLBew60H6ME3vHx/?=
 =?iso-8859-1?Q?Z0kiPr6qUDXkQXGnfqvuNgAefS41b+0I1+Hw7GdcBReU8Br2fdgdmWRL5l?=
 =?iso-8859-1?Q?IoFv9nGN2J9EwQGwovTLM9byXBJOa6yXWHJnFx+aMLENkKCeWzlKJX+5Dm?=
 =?iso-8859-1?Q?rHJCA4D94kP/H1/wbRBo8t03NoVWblEd6ciWcY/zLypv6BXDM3yxGaxk7a?=
 =?iso-8859-1?Q?firzmj/46OAXTtmhQlLooOqm3/YIFOzZ0/wgqDDOzwBNPl2kFzdaSUbVSv?=
 =?iso-8859-1?Q?jk5uBRbNbMcgAX5UOE2uyMV15gKYQ985Z0x5/ga7mSsOkx3BeK6aATgE4+?=
 =?iso-8859-1?Q?UDILWpJ6tq+xgc5MDFL6mBxsRQmj1MGJAZbyVcRuumPTI2Ou2c8v/CsdFK?=
 =?iso-8859-1?Q?vdYOI2SCnv/EBG2cTReg8xDMjA9AN6SFRR+463IKOidXENk+N81yHUrPN9?=
 =?iso-8859-1?Q?EIudWUZ4QIR7oyZXBCaE1lcBCabjtt8hQc4/XhsND1kPH9tcGzvURCX6Rx?=
 =?iso-8859-1?Q?BwNkIcAyyu6MjdT21LkN8kjzoeWR9zeDjkP2l6HvU2wEUNBtF+eH53QyBc?=
 =?iso-8859-1?Q?ZrIr8a8KEDNJoeGo57waBGzXVy3r13SN5v1X0W3Eanq+ZoJKlGPG40uy/m?=
 =?iso-8859-1?Q?RnzmTqa0jWiIAVsSznEJ6yYRmYNxk4BmJRCebcD28qmMTOGjKGf6pHPG4F?=
 =?iso-8859-1?Q?M9yc9NSI3Hi6oz7rGle8SjXTr/4I0F43+W3DRJFACwyOcAJJ0ECnu7PHVB?=
 =?iso-8859-1?Q?WI4rs3UAbmj028NfeRFUdrSNP6ePcS0lIYY0UftqKxRughWLkrM06ZmeKk?=
 =?iso-8859-1?Q?8PldrF4NuyOmoQZE44FY+ADfEPrCH/9Dv5FjI5u2/i6ippqWTKfj9hymZ7?=
 =?iso-8859-1?Q?09nXarKljRwed+JxQ1KjA5opg6WtDJg/GXdGXgypGX8kAYdN9yc14svaJO?=
 =?iso-8859-1?Q?g1W4+woX4Jz/+6bXj8nBsk2VaRJpwjOqaEPvjKFz+gw74+uGTNvX/jjNqA?=
 =?iso-8859-1?Q?BlA4gJSqwTBLOCPBrTgEjtGnAO5C5oS5EEIpKJKG5U4LAVpID99zodSbSu?=
 =?iso-8859-1?Q?KxuBjhynUWo/S5uuMVBpH6Y8uh/UQZj3BFUtuUtRQKqHT/cuMLva?=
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
	IPM7XQxY8ET493xuzY+rSL07Sp8XrDHVp/YWIwvHTGHLDF10zwnYIXxYasqO779iHoX+msQMIOc6Mb5z4X/S7u7BjVtqcDwnnpe5xrPahMGsIXmmbhHulLjVo9FUonnb+fNZnv6L6qP0/5GmcuUTXNCrk2sIck5CU9kbrbiqZjqTDSY/EQ5cyHQnYTCC+sh4VWl/1rLJTGQAuR0xXhTc6Afi8oJRBOPV6y9hCY1X8+7tA6bkwlBpZPI0sxIKuTb+uSeobEi3ImCQPNe8/GWSe5h3FSSA2N4DCcs8yYv5t09On49gOnKe4vb/E54vraoM9qcbbL4fBX5nrRksRTT8Pg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	vCy6m8NCcPM+L5oXkAksmPC8R1KMMG9hJa2N60VwFg9S0Dc2BBTWwQPn5M7ysYVmFyD/Fx+0SEjUNWlGfxbKzaYo05x8qXuqYoLi6ULd+W5OF50f54svEoFE1JCB3cJJwcbIiZreUL3sKesRpphLHZJa3fDLL6wN7lNO1TepJDapnYwpA4Yqkonhm5+hRuIs5ESjffgdYjwZNvlkui9VNGJXvVGkXI8xYMW6P+CuD4pIL3zp+hmPh+Wfe3gMnipFmfdMD55ho3dkW7+ZOppyuw0oFzK1sXWun9wjDyGFqR+MRtWDlb4mlt8TbTjbcABhVRYv3k9ihWo65hIfuBuMm+Tpn8aI4+5D2ktkdLzizCmdkD2puKscXfnHNXVYyMX1rNMljeTWWz2GGcYhjNL3CNsV7WyhyKflae3vGcfuQQn1Lj6HaPKgtaYZRriBI0xQeDI/ZI1herBY/ammPpD9CMtPepnmlxKGUPtwfhNQ5vvmW//EKGdq62amAEgN0IOppFLGThDJsILYsJJ0uGvTxFwqashOxih+1KVmEQrsy1Ze3YKrD/6jrFAAK0tyP14hFh1JcIY5F5Qo5GFVWyoj9jLHWkkjOrsXSVOtt/RDLXg=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 44078d73-5ab3-48a8-80c1-08df5a9cc093
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:15:40.1881
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WU4K/lBVAmW8o0Y2lCAbwdunLFZE+XIIw1/7flTn/Z9Fp+/PIaWnW8yIbCFeN65AUP4jyGInR4gdb1EYiFVT+4XgHOBOYfwznuRCWe3wPfY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN3PR01MB9808
X-TM-AS-ERS: 40.107.57.86-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30382.006
X-TMASE-Result: 10--7.221000-7.000000
X-TMASE-MatchedRID: u7Yf2n7Ca/2xGL7HytXJtK3yCCVZ4BqrzH7BQ1x11jtAGnCbGe2DB24v
	I3DufnB1sFSReZqMcETyccmS9CDQz6jJTX26FpORfRH3rxZcvd9t8Omlrem93uP/Ou9Mb/wqOcw
	ijE/UAd30lfoqfpns+28PRjpodlmzDT0kQ2SBeEA/WcEjNlwJq0GoVfTbC+0P7K0MXpoUDU2G2h
	ekUE2c/WxVuMgognsfPQ7jszYSoJ7eKwXabSI7J4ruruLIWfnxNllK9Le7z/6t/6xDmpJ/LNFVo
	Iq/M5jb5JrN9/h+EXWvIGexPMG3BP2RVeqQBduyYHoovRaaWBVimmowi1sSA/fyqKhBkfVOJU0n
	G3tpe+B5MplrLPgz9yH3AqMBruEt7T9iYQGRXx6AV83PF42vXsPWnWpEfkV6nIvV43r+wjo=
X-TMASE-XGENCLOUD: 8b1d5197-09ec-4161-85c3-844b75648d94-0-0-200-0
X-TM-Addin-Auth: Lh6BQObedplqStLFk1bUZZM/Y8QVgy/1ECUXTzuhbdnIEzDSKYk2P9pT9EN
	4zIgiH8hAjG9XQm3Pn9dxpWsVKZa0IMQVnDLrF5V+OwiHmU6FP4KHuzHY9c7d8WSz4z1Hzz/FQW
	jufib9fpMBSnJ6ihwleV2YUE4bUM8M6FfZijetv7jT+vI7RPRjQh2h4vkR42a4V5VG3A4Y84Wyy
	BW3ypMlL36/KlnMaS9ww3Np5o7w5nEr5jHxjYoAp6b7wNgbgwRlT73DuCcwFmhcq1qXHnrHPWs6
	UChWjBG28KXmPaFYjiVeyd59YSRr4Qo+6qbUXVHlyvaRNO6oldCPB9RxZA==.X5AvWDfo10GdcD
	qIIcmPr9MSE/9xeinRimlMomM0OQPJxZ/RIvHUvdjBBW51rHwm4lurEyfjMKtBE2NJl8480t6N5
	SedX7OucsO+Soh15uJSOikfNo7QckVr+D/frXZjJztGkgsb5BKsZYJHGLSkyGJqtijsKWgv6pvr
	7oN11aR+ykU+cFAO5ZkfmKTRA8CE5zk23DwoQd6j9dHaM8EyG/HMwOHFp+eP7BAFZtQ4c+z8gAA
	C0gVTsOPnw6Fa26YYowBlMtzTRMMeu/gykmhav4e5UnoHYYL/8tDWee5k1pe+jxjxxwHdaS4Th0
	7Z+pka6McuSfCKf0oRq/Nzx6ZJnQ==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: ED4A1993525720BEB84BE3C1B54EC44F

Willem de Bruijn wrote:=0A=
> Please address the Sashiko findings in v4: in patch 1/2, extend the=0A=
> catch-up loop to cover non-ZC tx_napi queues up to max(rx, tx) queues=0A=
> (and consider guarding the NAPI disable/enable/schedule sequence on=0A=
> netif_running()), and in both patch 1/2 and patch 2/2's=0A=
> stmmac_rx_refill_timer(), mask the channel DMA IRQ under ch->lock after=
=0A=
> napi_schedule_prep() before __napi_schedule() (matching=0A=
> stmmac_tx_timer()). Since we are at v7.4-rc6 and these are long-standing=
=0A=
> issues, please also target net-next for v4.=0A=
=0A=
Thanks for the review. Will do. v4 will poll tx_napi up to=0A=
max(rx, tx) queues, mask the channel DMA IRQ before scheduling in both=0A=
patches, and target net-next.=0A=
=0A=
The hang while down is pre-existing. Jakub asked Lorenzo to fix all the=0A=
TC callback bugs while down in one series [1], and programming filters=0A=
while down may also need the runtime PM reference from Lorenzo's=0A=
"hold runtime PM reference in setup_tc". So I would leave=0A=
netif_running() out of v4, unless you prefer it there. I can reproduce=0A=
the hang on an ADSP-SC598 and test such a series.=0A=
=0A=
[1] https://lore.kernel.org/netdev/20260831172632.64aadc2c@kernel.org/=0A=
=0A=
pw-bot: cr=0A=
