Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796124719;
	b=JU22jQmJcDd5eXUqwZ7vt9H5+zwzXRipFQl1Cz9lhp8lPRwI0lu3aTH5Baf0FPmNeExn
	 RllTPn5xjufsT0ZA0XjF5iOPVX+U5A6Ux66r0s7BQjt3Ie34P+cIdyoETnvPyVr5RGwQI
	 cQaSXkKu/e/Ukx53hjP9/L6ONGv6eWnr7DeyJCxMZ6vT249ls0YiL6k3Y28d1LcKJx6H5
	 RIw+k0Epr205us602Xa62AWC9ZT11UsREKy2iil7GBelGaYrvv+1U6/3nl/qaHN1wPKnY
	 j5MQOXA+dTzCnmtRht/1JyKHoz1z0L623lDWoSdltJJtREax1mQzTGVjTEpT/Q6BQjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124719;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=WzimK8UnGhHMpMuvZ5P/+KreYmMc144oInCAv8dHyxE=;
	b=zPa7zTmYYQWp2xi6dhf8uyZDm13f3e8rXfjWHId/211/ZWI5L7YCLs7bT+/Qj1myxFX8
	 tkwNwFZaZcvyIrtBuTdMOZ7SbDHeVMGwOZmkv2oCiybL9ldSs3s4ls3epfOfdOCkT3iPb
	 5b6f7qVO6fJ9gt26l5e983L2BvetT0Ts84HXECldx7+XtvN0THwJvxu/zcZVnAiqcFPc4
	 npyYuWHvGFHL/J3wkD4rUC/5Fj5icRKGUaWVA1BMs7sEF6Ec7C3viG7eWqPi9gKMq9noB
	 GhsVxe1ZBhqW9x3uxGUqiWTpifyCMEFfGD8kl32jOqKd9/s9MwCwyfkZGhX6Bc5NqvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bEkD2hw8;
	arc=fail smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB24C606A320;
	Tue,  1 Dec 2026 11:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB24C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bEkD2hw8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796124719; x=1827660719;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=WzimK8UnGhHMpMuvZ5P/+KreYmMc144oInCAv8dHyxE=;
  b=bEkD2hw8vHWUBwMnixHaiTjDYGwEpykiHfO7Ysfy4HtJgRpOhobztdEb
   qLdkgm5zo1OPT93dr3sXbWlzPfe0zPVpV2pfTeo9CHZgH/zdhBhqe6jfI
   SKLM1wk1YhSqR0KAiDquR3k2rECzAKZ+N3W3TmGuQ5e+6zCgteyWtPuLv
   5A/2OmsFujDVFY3KfreUnZtmd3FG/fEcHcpCU3r1SkKJRAjY/+HSbo53u
   qSEc3sy3kS+VoMlvfh3toxUQo6oqrRwLZuo/t3IN+ArZUkiMk2WqyZDV7
   urWUNvRoBy3pQv093dKXQBJhy/DxagOvah3T+oZsJih8YrTbWULixdCtN
   g==;
X-CSE-ConnectionGUID: WZoPZQUNTzG5u3E1PbFwhQ==
X-CSE-MsgGUID: OzUrYfJOScyWkuuh54/stA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5093593"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5093593"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:31:59 -0800
X-CSE-ConnectionGUID: x7XceK61SNW/2dIjz+mcQg==
X-CSE-MsgGUID: 4ECQ+zVNRRCGaSH3V5AwVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="14947606"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:31:57 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:31:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 03:31:57 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.32) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:31:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kCZh7kj86PWvmFcRI1Yxv8g8/VKvFk1dIxhDtwHjCbSXtvd9JzFP3/kS+Tz9Kwag5ZHf24FUm/kLzWjUDhz3d0mUkL0dXF0llg3/lxtWlqmoiOdbvox6Q+xbZMyLDGbGqCZb4OniQoQ7+Svfdw/DcUjHtPEzwwv/78r1cKY8vsJD7139TcmM0seltblJQs9s83U2NihFOfRmjB+5KA4V7I6uXnH5bF1eW0eafystQDOe80dYWJZtGNORHShEr+wIJeAdLvMWQJGyl/BLFJqAAvCxgbZ/e2dcSf/utSbkXP0iQy3yJyq2LucrVzWipvTZezasT+Sasd5edttgpDTzOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fd+YzfY7Ntc0IH4w08dQzyWywu0FBVy7Rxr4kSXfUDE=;
 b=TK5LvI/DvgrloaOHp9TXDoUKl3Q5MUIbryBgJqNkQQNgNdiXXOht6q2VSh/MlX1++lQXyd9/qMZQueo7uTBhVSp0vb0GLI6TqQjusprHj29MLMRvUvRYN2aOCCo48lWEJ9d4576KoibNKv2IYzk9zcP4Rafu7E67dAD3Sxh0DcxBunLzVvNtMIEoKhRRftcegL1cI3nmdH9kTTOWplDyVjR1D7X3fC0h+2kHV2bt8gWTrz+iXal9bY7mzypQvuynRZ8xDmX4S9eP542eJu9k6QWQJ39X4PW/LFpUjbAJBqkpzG8HW3h8hF6ZHmjAztNDbB1lFJZUNMcp50VPzmOsJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by MN2PR11MB4567.namprd11.prod.outlook.com
 (2603:10b6:208:26d::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Tue, 1 Dec
 2026 11:31:49 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 11:31:49 +0000
Date: Tue, 1 Dec 2026 12:31:45 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>
CC: Magnus Karlsson <magnus.karlsson@intel.com>, <netdev@vger.kernel.org>,
	<bpf@vger.kernel.org>, Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH net-next] =?iso-8859-1?Q?MAINTA?=
 =?iso-8859-1?Q?INERS=3A_Add_Bj=F6rn_T=F6pel?= as an AF_XDP reviewer
Message-ID: <aw6wIaE0pDQdmhL7@boxer>
References: <20261201112759.1235165-1-bjorn@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201112759.1235165-1-bjorn@kernel.org>
X-ClientProxiedBy: DU2PR04CA0267.eurprd04.prod.outlook.com
 (2603:10a6:10:28e::32) To LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13)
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|MN2PR11MB4567:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d209fb7-2da3-4df1-6d80-08df4f9eb08a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|10067099003|11063799006|261022105027099003|56012099006|261102123227099003|261021121427099003|261022115727099003|261009223027099003|261028144727099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: TTplsDlv4a02V0MePVjInLjsNzThCalPOddwFO+Oq8NwZl3J7kScEmMn77QEmgB+NKxu1GBw9q9g5C6MnY3FoLFGbcJsPuqa+7jKYsbEnlyKYlB0oalH5jGSNHl5kI1siF27txeBeCO/gxqYqx9bpRNX2NSeI1fOJGucaO0RgeR8/w/mZz6b59ilnaBrZVYmUKGpBV2Alcv0Tzlh/O0MUHhiKT82/pTaSXc7Uo06AoIBStRnZfslGStEcV17gIGy6N0O/CTGP2fWtPF/ekGBdhBTa7bLfedQkWHdOwiV+WN6iLn+9pdDvLGz5zePc4uEHtg/EmP+ToO/jjnnC0/BAC9Bj6e+OsJPjxw6vrNp4KWCgmupngFwm/4vNqTMm5oddotxhqw832oLx44Vb9N7Dmn/lWwSAqJt3Y2UX4Y76xataHGkRaW2h9mNwsAS6EhFwZ5aE2+jHSpo1ljHNcw6yCF3MR2SEUUsSLBsx5jMN67y6CDYPNFiL8Gogpg43Z5NyFcPP+hDLET6Lq74gCQBzYz6q+19FulHWw69B3Z4U0N02TAMtn42V4i8D7xlpwvu12PCFkQw/BBiUvALZM2wt1Rh7iIENtud1uf0BA8mhEtErtH03QziUxNxYQX4svuqPdpyk8rNuwm7mRja32uGWHAP0oJ+/4HQwYaBzTJqRs8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(10067099003)(11063799006)(261022105027099003)(56012099006)(261102123227099003)(261021121427099003)(261022115727099003)(261009223027099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?7lfLbBW8SPLccziyIR2ueWKTqWItARBPFqCjzaTcT9CycxDt2xC7O5eVdJ?=
 =?iso-8859-1?Q?jLeezkFTeN0mqUnk+j/Na8jHVkjKPdNwl4C1j+EPCpBUCrMKhQ+JLnshhO?=
 =?iso-8859-1?Q?/EH4rmdmw0qAOKProXDCKgSyIYqrFjduq6o3v2LQhvU5QqaCqmAGcLzJ+b?=
 =?iso-8859-1?Q?waQiYf+M8hMqVHBgBv977qYaeq+C42irM6NIgnCU2UARTIr74oi62zHYGl?=
 =?iso-8859-1?Q?e4TkxUET72X0SIqGaAh86JYkmJaIAE8jZQJ7sYujMr/tBF/sRaE/ls1S0e?=
 =?iso-8859-1?Q?QPr2BDmWx2yOBGS5uD1rREe7bdm/mXNAcD0dzxu+e8QtbZoimg9ua2ZRu2?=
 =?iso-8859-1?Q?Ue6ospt2JQemjlswA8wp11gHWd1TMdQquPfQrS6l6Wk3v4e4of3rq/gMIH?=
 =?iso-8859-1?Q?h01UYolshxNvzCIEblTRYbGK7opls95XfcfnVdDkQFwlghOr07UT5nl9+s?=
 =?iso-8859-1?Q?LUCTclLjWRpCS66Ekbi7ZXfjRQ7eVqdOR6hpsiNdKgGDd93AEApxt5vKzh?=
 =?iso-8859-1?Q?ozi9JeyF/JFEFmMSTV6gsudbgwwXhmM060tiGbBMpcRiwombFEaDv27t9D?=
 =?iso-8859-1?Q?pgvYHrjD1REc6hMi9SbejICjDQtij68Y/gIfeEm+pUxQW1CGjeXNUDIdci?=
 =?iso-8859-1?Q?/+p74dwt4b0EL4Fk4HpHqyAR/v8SfksE4ivSph5w8VqPCY8Gwx5/rG0udL?=
 =?iso-8859-1?Q?wfsC5EN9761oVlmZcNuEQdt0QWQwTPmfP1k3TuVjEHuYxFpiox4P5HkrQy?=
 =?iso-8859-1?Q?3X4KFu4QMOFs2lUABX3oiJRsSXVBpswmuRoF5o3ICy2SgSDhyJhjVXZlBi?=
 =?iso-8859-1?Q?+6voxBMqspmRYnscaUsBZ7JbaYTRrLKZLFUCRbcrWVYVwOC/cn2URUQ2QQ?=
 =?iso-8859-1?Q?9iEbgcp2yYmT27hNa913ICYslx/rETOlo1zqYdsJ2xMo1Hc8K/0EJ55KiI?=
 =?iso-8859-1?Q?sxdSI6A7Ip52CAJ9/6uJISZvbzH7dfEQJCHZBh+1a3JvQQ51GcuxIOohjB?=
 =?iso-8859-1?Q?RQShk2Mm+8cNdyktzqKy/QtGb4UZNwPE/NzwaSp1qXjkyg8yhErtW+iAQN?=
 =?iso-8859-1?Q?hh9CdRztVp3ciQaHfE+N8+P1nYNOkd66aohLUAbdUWEuqun3iSeyY57nTe?=
 =?iso-8859-1?Q?r3ZSUbtq6hYSLOp3wQDTuJO3bSbnXY0IAN22kV/cbPA/qkHy8MhPjFARbB?=
 =?iso-8859-1?Q?pfl517x2XET6AzC1ed7KKzFWNP5lLFqkZmy7burWRucKmVdAA/kTjP3owa?=
 =?iso-8859-1?Q?ipWSzoomZkII6VSCVbPQnoQAcoI6vlQEVhbBRgFqdnX119Nu+59B6SxG0k?=
 =?iso-8859-1?Q?Xuk/wo5HXElwNuPUfsg+OPHRdrjEn9Ujj6PIQTpTpMindLr+A1DGRaHaSO?=
 =?iso-8859-1?Q?GAoWns1vxQP1IJltylL+54ol5ojTUl7FPBGbnfX+Gm2Nr11d7evxmTnO4B?=
 =?iso-8859-1?Q?4FJmjzRl0mHb1GOM/eR8Sq4yJcnOXhvr/3gf6eE7sxuvjxRqoWMeghBRHu?=
 =?iso-8859-1?Q?nHKf7YO4KOzmw7SPTO5rGpl72rp7CpZRkcN8GExWygCBcDVb1QlnQC8Rui?=
 =?iso-8859-1?Q?9yEHQkSoOJCuMNsxTV+qd/aCow2za4dElj/8Gf1bhOYhe0lY7bgh9Budsw?=
 =?iso-8859-1?Q?IxnLeOUYRfRmzJ0GtucS6fyYwzdq4RXrLtl1N4JC+KDEhODCl39Uc9jkJZ?=
 =?iso-8859-1?Q?aCNbY1onqoXdnD8jab/7XpXNvoGnU+Fx++9/XWB5VFSL5yrGr082H+JkLY?=
 =?iso-8859-1?Q?YXvYinJPx9UMK6zkrMGo97qT/1Mr0wzwKvd14KVczBddUi395T6ttQQ9wC?=
 =?iso-8859-1?Q?JPFWkNjfAK5t45SiD7HHWmA+HMabecA=3D?=
X-Exchange-RoutingPolicyChecked: I1WLeyfxhI+4A1585cuxTo9VlkO4sn8fq04Y5XxcOgZxErbdsH9V2FaYjNJBZGo4wEV6q4nwjAAzqGwrNH9zasz6L0XC1xer83Nu5F0z3u8uiN4mcP0gF4AUOle6w+4E+dHSpxaSE3u35tzt/U1XMlV/FHd2efFlxO/H8W8Y0rpH0ocQvtECBHjL7IppoFoGmPm6mxSZxQf1GCpPFf27U59R+4+WTIZwgMW58xH/6UB2uqvk0fZ8+T/ewm6EBr0PRTZ1KZuyCgnQmMqkF3juDc76zLhEuhe/Ny6o8MV6OAgVNb+LrFO48Mw6lEPzQasDHDYH7v8D6Eu/6tMyOZyM7g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d209fb7-2da3-4df1-6d80-08df4f9eb08a
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:31:49.6090
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zfjvZtRURC23Ce9NGXT/JnQ2LFPqOtZq23PhQMrkcZhUNjnXnpFA00pFI46mA2XL4Fk02eO9hWtdONzPK7W0lceG1TMcB9ybLiK/d48By+s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4567
X-OriginatorOrg: intel.com

On Tue, Dec 01, 2026 at 12:27:58PM +0100, Björn Töpel wrote:
> I'm working on AF_XDP again and can help with patch review.
> List me as a reviewer so I get copied on changes.
> 
> Signed-off-by: Björn Töpel <bjorn@kernel.org>

Acked-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9336fa93ce38..bf56122fd3e1 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -30570,6 +30570,7 @@ XDP SOCKETS (AF_XDP)
>  M:	Magnus Karlsson <magnus.karlsson@intel.com>
>  M:	Maciej Fijalkowski <maciej.fijalkowski@intel.com>
>  R:	Stanislav Fomichev <sdf@fomichev.me>
> +R:	Björn Töpel <bjorn@kernel.org>
>  L:	netdev@vger.kernel.org
>  L:	bpf@vger.kernel.org
>  S:	Maintained
> 
> base-commit: 02e8a63b4685a4321c60d562edabecc097f4a0d9
> 
