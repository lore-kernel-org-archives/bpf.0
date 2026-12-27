Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798367677;
	b=D55e+mLtiAIPIzzOzc8/ykw3kMgpEIMPn+sMtlJ9kSFhthNgWagC9rKoyxnYb2+dXnXB
	 MuFhV3ac4806NHSrC4mirpgc5M5Aw8CPdxzY15DD2dZ1x8GzEgMNEwV5m5acjvW/Fzsz2
	 M6yREQZ5cFmbgJg19Up0QlzdKPWpHfA/53NSYfZnuaYt1o5orVBOgYfIY5IZSdzHM0LkL
	 U+GaRzFfN1akONAj9v6ZP8HSqJ924SQEKlji5uVz3hBGxMIiqkmxLemOjrSBYhybQZ3zr
	 VEIHTu9sxlTSWJjPBQ2MOCZBTZXjH8609Bp1t1yxwvVETdqIywx2qotgnzPbIkRnA0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367677;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eB57+2E30lRkBjRLg3hTZ+swh4CrXw8wqC2f+5UCNKQ=;
	b=J/K2tMBYHIHQHbhsWSw2TKP5uLc/RIAhTympQ+kju1S7HNx0frN5M11fdsS6c3wQXhYz
	 Q3U7fvj2dKy5uqiTH22dCM7wtNb8Z0DZTrMdCBKNLMdsvMBFUKRbP9ep9LDddAwDQjYLH
	 3FbXmV9J9p5DmwVYoxKMjv4nqYP8AUB5T3uYWz22zbFvpL78kE2P7uR4e/vFnVbfusMg8
	 1LKV2UnAWjYOz0sjkSfNTBzXVUSysaLe6yFYAgGy2kkUPQaTliNw5OiVaFrC4Upb5xUS5
	 tS68afO7+pH3YGgJ2brZeAZt64uj7kxJi2yMxgxNDS3pAndRa+/DHDn5j+EhVArgm1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PV81sOde;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.15
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010015.outbound.protection.outlook.com [52.101.61.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08895606A31A;
	Sun, 27 Dec 2026 10:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08895606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PV81sOde
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wjblCsKeyzpb+2RgJDFfg3YA7XU43AQDAZUH7pusM5tlOuP4I1nAbsfmxKiASShYiNu1+IjXLM9NrPKA6l/4+YVXHXgsAoHVFgK7vOy+ZSUBpvFp9bj6cMz9DOH7AHh7vHJFJqp76uXNYBSNhz/PkJ+7oCHAwfsds0C54xomNyPQxSdzh+Mhqe/xLI3dwSuqTHcRwsaw5RGCdto73G9bdLFMfAT92+Hgk26SL+dCMXzJH88Dnda++B/3vW9i31AuLnE6VCq8iq53R3SWtqdlkK2eFC5M1ke45p3N6GM/Axhu5bb/qzfVM0R8G0g5bOASF8nz3tnJq3oIDPmLssRPLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eB57+2E30lRkBjRLg3hTZ+swh4CrXw8wqC2f+5UCNKQ=;
 b=ym25HiCrnt4L39ljcpH1XPxJGAhm+yrnWAShyEO4ADIz7mc7bksxnsef794XPsa4yu2lg47HBSyySg/hrwnsj/gO9Qt0n3ibX5nO5fedgH5tALPQH1m43WPeQc69mS7lBoFuFtvmKT44DjWGnjciY2PaHQaydFdARKt9nWM9StSZzmpuQ1stT1aj6NT7sZv6AxWurYMagR1j5GF/8L/dU5Rfi2a4qZ9UcjZV3xDvICcFXWFmG2uAorSSQucEl0D/1LdqCAB6K40pnhHIX8bqviTpMAP5WigVlmCnY2diJBtVqWNOEmhF5RMVYYKl1WzwjI4dSGsVMxCiBv/daBuZlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eB57+2E30lRkBjRLg3hTZ+swh4CrXw8wqC2f+5UCNKQ=;
 b=PV81sOdegit5hbwiZAQ5KaEDbnbSwyj1rjGeCvVk+YWWzoWf/66aPNYtBteCRw//bW64jn4vT2DVYRYPH4NqoBgSYjOSshsjUDn51xyOQ1GrfiICsWL+JgxirYMpTiLUJMXWYtfCJqPl+ZwGBtWQUl70fE8fyj/6adrFr7BCTK/5egATGDSmAtSD25k+Oj+y2wTHGcgR8aFEL6iySHaUX/Uu3DcBWYdnmo4vc98jnpMpxJkmL1umvMsP/PEHRhimhtHsdFInHpthAEd71IWPgSUillIk6nNWLJIZxl49Qb7bkvqkaVBI5GE9rvfacIwi24PEH6J2eb9/jQng31uesA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CH4PR12MB421003.namprd12.prod.outlook.com (2603:10b6:610:51e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 10:34:33 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 10:34:33 +0000
Date: Sun, 27 Dec 2026 12:34:23 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	bpf@vger.kernel.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
Message-ID: <20261227103423.GA3890513@shredder>
References: <20261227092827.19088-2-bestswngs@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227092827.19088-2-bestswngs@gmail.com>
X-ClientProxiedBy: TLZP290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::14) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CH4PR12MB421003:EE_
X-MS-Office365-Filtering-Correlation-Id: 45e98655-4b98-4179-a30c-08df6404fed4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|6133799003|22082099003|18002099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4P7Hy/cfQzs9jpr4EqOneArS88ip6K2391UL7+td8HEsJkZw49A/dxhKokRbYeWcL7wtsbq1m4kzbsv9ECGFrT2pod3+msc6x4rJ2o8BR3uaGPv/8eg2nRl0iaTH/y2sRbDuwD5zhmQ7+3WGsHSFpdr2UGo4EOqBPwiAwMVj1F7R+g1Km4qkZz1SIt49IpUSqsxnXekpugWI5sN0rgnWryOpPG++OCGUjbTYDYYih7LEo01D1BF5M7QJJCwDdg1cE3b5EtMKUyOQL4Y7crCeJaSS8FiqN6t5yMNwYq1RX3+33om0aliO9602B3l0B9OwI6NIC2YuwK76W6SNRdxTFh9CsoB9OeK819nhd/DqKz2Ln2Ok7aVMQeU5mAMGXIn03/pNawoazfr51opBe3IZRo5TnwA0olUVcqKR0beuJHXQoqEi2/wO/mWca4HGAlXvGB/eJ2WLiCd3h3w7scI7P3T+KA9EGCnkgeGl+aHiT1OIWQvXQIspPMS9KLZN4EJ9T89a01JsjaoIcRd37d4PqonKXPuaAEzH7Jl5bMi46FrJjMKJpOqwCyjSFPAhnfWDlzJrS9ud+LsPcBRBwYk0rSgQoteeXeVRSjRZxLCWfQYenzpfAIXgvnIAFHYWJAPo/OfOxVOQdLof8qyx44m2Y5QSH3jNDPK6eMbkZEKrejM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?t4fwdufbAT3lCPTMRu95BhnfirZS4tdQ6rI6eovpJJWNreuYcZ6Ao23jPh3p?=
 =?us-ascii?Q?1omxtyBMUvJ9rZbUqPPm2DibSC7v7BmMzKfCRXGMRRSXxCCk222aMHTsPGKK?=
 =?us-ascii?Q?RL4+ScRX8tJ3skiMhxP225pKa3Pi9vvlH/WOVQgCQfbLhO3BLCW5wOIKJOFA?=
 =?us-ascii?Q?MtuC9jD9bIKFunJ74xExfVwXP8rfNbUCr7tjPVVabElx4uEs9ONFyIBUfe1J?=
 =?us-ascii?Q?OTxmqerjN45KescYVxEM3Sx+AsgdCZg/jopuvKW+s+cFl6qN5a6x/r7JBdG+?=
 =?us-ascii?Q?zfcVjqgNO/BkywHK3VgnCb03pvb6pknhoiBRguEFs+KzFAHy3eYSbH0wuJkS?=
 =?us-ascii?Q?oXprtNz+MfskPKx5ytkgsoMx3AK549Ii6pJgF+wyIkB5QTPfLhMeGBoP5RaY?=
 =?us-ascii?Q?4uNUkY6/rIJN2q6WtK6TzRcNKpdK1G3ddC5JLoV7Fyu8YAOVsV7EzpvuUs7Y?=
 =?us-ascii?Q?uPhhMNSZpVKmtYwOJWwoPAQEnzsRAsdL9mHupGFZxU/DzY5w6z54FsfXgnIa?=
 =?us-ascii?Q?JcUwoHTmuNh+OOHWFSWFcvgakK/6t4dVRJmnJaMeQj9zQuDH4Uw/s3QYtDeH?=
 =?us-ascii?Q?4q3orhdt9QUqUPJLYs6aJlBBs2QxKUOgHVzJTqaLXuaoUx4ERSs4W6u3CMky?=
 =?us-ascii?Q?IxKe2Wmo5zccCZmyOI5vdeI9Lua/f+qwoCogjQINttmZwFkp2yCK4P02r40z?=
 =?us-ascii?Q?JdOkrz+CamhPQhunEq3/XHbom9Q4kZ935wXCPduJZaZq9V9ohhJt6VRCNuX5?=
 =?us-ascii?Q?u7gR8l+lTdKt1koX4vMSJ2CbR6UvE1kJZvS1oPze4e2X5TH+HM9TfiM8z7l3?=
 =?us-ascii?Q?++ZLyBLBDiD51H6JHr8OEiKwBSmh7708ziR9g+Gr59irIOqSS5HECpmmEd+j?=
 =?us-ascii?Q?O87wwb5j3Yr7vObyi8aLKAB84iDsrnNQespDxTvmBrzrJhDxk4XyNsn1f9RK?=
 =?us-ascii?Q?JLYxcDS/fNN/R8i+Z6i6Rghk+OgOjuppQRt0XMWypB6A+4vfEoKXPzjC0sJ7?=
 =?us-ascii?Q?JTC6ALEW1H5MTsOR5CZKC6wi7BZKTKD8fhdzFDMPlpXWh5AWau4dcE6tVm2r?=
 =?us-ascii?Q?RcfuTtwX7RwQrLk/NnMUDmggF+IG8i3w1OhIXJhS26+PBUhGHh1/2bANG7Sd?=
 =?us-ascii?Q?Ogi0KmniKC7wG9eebDipriCaLJE4u7QNcHG2ih4inas6Yd6KSpPeWa/EGmtt?=
 =?us-ascii?Q?2UXD7BkPkrXzcP+pM2GEdhYu4tYVpK6D+9WJ8XkKH0nCQwGIA7UwLK4GMbIB?=
 =?us-ascii?Q?qjaXX6ANuCSDU6B2RJZxnJ8KmW8ZfIjXhIM1z/EyEF0fqF5F5cD/BLenKgxN?=
 =?us-ascii?Q?p+8ol3gfeXv6P5bS5t/OpjAB6vHJJRYvBqvpuJDAtdoFmZDZc8PZ47fvnC+f?=
 =?us-ascii?Q?fNs+vmTWuVcAqE/1jQbD9BlTbcS0RuqBOspj7BlkYEzyfrZ/ALqEhCodMSwt?=
 =?us-ascii?Q?82oq4RYI1gthCpPB4k0izFrgAxYPP96hND0mounPUl139y5QVBNAxqxkcR6Z?=
 =?us-ascii?Q?Jpk/ZFTFc1/YH3cAcf9c6TUB7i0etigcPKregZ79cp1aXyqxHFa/ckOWwoCo?=
 =?us-ascii?Q?r2BuJwRUaQp8i8uIoywfQTmeSG7qyfU1QpspMjJH16E+z4UDx+gYOb7J7FFY?=
 =?us-ascii?Q?WTye82nOr1avni4L0ZCPxSB1LzqGp04fA4oVqDYBafxwtANqHLpAXTgO949q?=
 =?us-ascii?Q?FSd+r9fS4uN4AjWJLI09VcXkwmY3wHyjZkWrKqFO7xlekPgxizLzNDKB770m?=
 =?us-ascii?Q?HaWsznvEdw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45e98655-4b98-4179-a30c-08df6404fed4
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 10:34:32.9522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sFP4CW+HpvTrRqQcSIR9hdOQWIa8/sQlAsl63QjKlSgI3JGcyxrCf2v79Cnea7B5ap3C0GoPCAyTd7UwPTnFIQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB421003

On Sun, Dec 27, 2026 at 01:28:28AM -0800, Weiming Shi wrote:

[...]

> Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
> NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
> encryption encapsulation while rejecting excessive reservations at
> device creation. Found with LLM-assisted review, reproduced on an
> unmodified kernel in QEMU, and tested against netkit headroom/tailroom
> reproducers and tools/testing/selftests/net selftests.
> 
> Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}room")
> Cc: stable@vger.kernel.org
> Suggested-by: Ido Schimmel <idosch@nvidia.com>

FTR, I suggested adding the limit. Whether 1KB is OK is up to Nik /
Daniel. FWIW, it makes sense to me.

> Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
