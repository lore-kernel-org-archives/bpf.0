Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966035;
	b=otFRX7Sw2OV5dTABjSn90I3n8RweOhj0tf+tmP13m0UPk65NGrl3Lg3VSBS37DHF1gma
	 zNppWnzXl2CUFU5MqS2WiQQW45bZJANJogNseQbbNHo2eHXbLjudE0YZpy74zqciKkOuR
	 lj8HCo4jEvwGSQ0E1Wet1WyD6Vq6c3Ppzv/P4GcPgJk7wIYsRHbz26NLLv+MB9WXjX5V/
	 masujo5k2Rlg/ENzxEN5NOXHCLpzE+ru0C3ifxqGK+vqGdb8xRIWx14BgznqjiO+iekOC
	 W6uE+hOhqvcSWW7Woxz6QypFdEKJzkkXpASCvAqDkx/fgLfWqyq1ewUGXo3NSIe4MLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966035;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=7q0xuwrAnJwrA0tXzLO8nmHwIRZXIRLXsOPf8SSrJec=;
	b=hDiEmun6HTbBzVuzMKT/EsHf9e9quwFFuuVPk6bJuEzo+AJoA+BJnVXNM0DA5JgGpIeZ
	 EDVBovmktO0cZV8HZw8Lpanzm+7u4wEAWabrMijYZD6F25vhR3zzLNkK9F2xbzm2WR6d9
	 SJFkP5AZnZLluvn7RvLGtSflx65SNJamiTJpy50I9daEaq3/nF68UujijoegP1gbz/rU+
	 /fXo0UeqdtHTDWov9R08pWpGPQNaAX7/3bnh35q11TtxLhssc7/4L0htpSzqDK1SULt6R
	 1p0xi6gst7uOxedCSnyHM+gSKgngRJJdC66KWq/eIVh6LXeTqixgu2Uhyt64l0G4RDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nzmPc13i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE37606A31A;
	Tue, 22 Dec 2026 19:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nzmPc13i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797966034; x=1829502034;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=bbDw/PqbGJ4xAE7wQ9e5YYgVnxi5Vk6ePky0iWI42iI=;
  b=nzmPc13iL6g50SkbzAfD+BXykgW3A+8h42tqPnPZGgaJZsmvdavoPLTy
   M8lHapbczROM6d4qWsndEpaVSBxE8r40FpIGBBpVa6WfmfK2YD0hHivtL
   EXLGuwoiRnyIv4ft/MXYYM0rJC6D1RvQIzmKml/BYUBviTawUIa0G6HaZ
   HBCDyof/VRLxDAwXAeqS0fE3nAL4C8s732T9rghTGOjeD6UAIUaoUDa3r
   ZlpOPP7vy0aaNC7QP7t8rDblAju9+9DK50FlXs1j8kK6n7Zgcmuk2hAAq
   K7uQJy2x/LSH3aGeFDzMkILAiHNeaeRxJ5+3ITx5dXPjwNtzUwVwVGyRi
   Q==;
X-CSE-ConnectionGUID: DgEJraTQTMuKV5INW4et8Q==
X-CSE-MsgGUID: tsamTo0wQCexQbhZdreZBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1839792"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="1839792"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:00:33 -0800
X-CSE-ConnectionGUID: 76Gnu6p2SBW9IHvZ4yvTPQ==
X-CSE-MsgGUID: fjj49NjpT7GPxEt8FIhCJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19278234"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:00:34 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 11:00:33 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 11:00:33 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.47) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 11:00:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UuTfmV8gFyZP62eTDfMDr8fdO0Aj45upCbBAnBTs+aq0v5edUg/+Dcprn6en3lMMkfQLgOuKEvies9OxHG6wXfCAZE0jwVEDLUCYhmn7dXgMLVqjeApYXxSjIB7MVGf/PS2857aDRISn3/3VycE8xb8IDXnHyy1EgwBYE1mAa6sl8Ch2B8III4vMquPjKQ6JLzMmyGNMm4ovkL/jcd3ZvQJ6bD7tgy/Y3NNB8ZogOqzRkyubWi8+7l11Pjk+nCOPHvkwknt4IhUFHARtF9CUOC8mPSmkGHn2Wzl/8z+G+snKXeYFUg0orcRDJtfNUrM3EFQJRpVnpet5CN361EfSRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7q0xuwrAnJwrA0tXzLO8nmHwIRZXIRLXsOPf8SSrJec=;
 b=n39Ii/SYeCYYKvCPCut5NZ3gXaK1K47o62nPNlivJG2JSXmQGKRvF5mdKkvV7XU2DnKXVp7ZOUEOpgU7l43KqQ++lyUNtyeATkRjKZ7EMheYKoG9zjsbU4eaM3ZbBCht6wkJq/gXlidGoyr9t3JMYOtQgGhjxKHkYMJHD7/ge7lkxEQ12hDeF6j8edSGi3pP7Ib35e/odk0w8ZCXGlxhJ0J3rW2NpBH4fnCPUk3Da0pO7kPdm2KFaPmPsJ5zNkMx88r/X5uKLdz946a7tGN7EhZOK0pHP20pfBRomL4nmiYrucHR91faWRKo1yQV6WOIyIRNEhkpHXYNyGf28HotXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by SJ0PR11MB8272.namprd11.prod.outlook.com
 (2603:10b6:a03:47d::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 19:00:11 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 19:00:10 +0000
Date: Tue, 22 Dec 2026 19:59:59 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<bpf@vger.kernel.org>, Tony Nguyen <anthony.l.nguyen@intel.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, Jacob Keller
	<jacob.e.keller@intel.com>, Alexander Lobakin <aleksander.lobakin@intel.com>,
	Michal Kubiak <michal.kubiak@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Alexei
 Starovoitov" <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
	"Jesper Dangaard Brouer" <hawk@kernel.org>, John Fastabend
	<john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH iwl-net v2] ice: set the Rx buffer length of AF_XDP rings
Message-ID: <ayrIr4DPByXTjzfl@boxer>
References: <20261218190250.53230-2-gsmecher@t0.technology>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218190250.53230-2-gsmecher@t0.technology>
X-ClientProxiedBy: DU2PR04CA0182.eurprd04.prod.outlook.com
 (2603:10a6:10:28d::7) To LV2PR11MB868673.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|SJ0PR11MB8272:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a6702b2-c006-4905-96bb-08df605dcd6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|10067099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021135927099003|261102123227099003|261021121427099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: m7/cMeiOP8lQe2p2RShpWsDYsp96uKKiSoQxaW0+pCdusT089fSx46/71CnltyP42aQ6AnuOXVLiX7GLoLrFt1AqVNeZKjPUIMGTf5OA2cXiKUxCXrodh5fNZfRyhPiC2TuTLsuwI9HIBfpS7U4lUiseOB5gGP6R7P+kcsvummwcsRZev1Na+LWBtXavMqoJUlKXgLrrRPJvwGh0DaEKxQQdh17maR8NfzV1o/nvM09PXX9c6r+YxosiFE0+65yov8lZoexEbbI4k5gkGlRCX+2vgsJlJwRuDAoWrcTSHibceN4t9+Q1kRU9Y1H0C4XhuS9FXAiDpPGzgGmF6WJab9KQ4F4480A+gvWyUpfkLPiUcPWV5IzZ13xhuD9Q2P0Ae2rFIhwAqSozbXsbgh9FvqyxHo/Gyez1b51hUXsKR8Fnis8xd8PqSabslaMrwCiZaa/pmFiZ1le9eZ7F7u5ohRdnrsDFTB1dnU2NapsVQ4WmSUJN2LvVwhgRbVTcPkb+6m/Ilwykipz8mREOXqyVVlddBbxDOvouLBWmjNCpijdBZvjImtjaV5Liod44teHDNrmhqdXHF6iao7hQenIRZiwdNGBTvIw+luaOiw6eD5RCMGqz6GtiL06gzIiC575j
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021135927099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Dv4sCE4XfMpG36eOWD91zQMMMiHlMeygf99zWR1eO2Rl4oefp8shnRhXqD2Q?=
 =?us-ascii?Q?TlbtoUCJMm0EU2S1lXvK0vtqFr6ogg8uJVOFp03TJPVBc+Yudy7alGBfdqma?=
 =?us-ascii?Q?+wdDgjimaQHlHRhh3DioKk2p9ajv9OsFv2Cfqvi/SE+QZC6xB3K0i3f2wEkE?=
 =?us-ascii?Q?92yc+/aDOuNhMN9PXpFQE54mOTz2jz6g9dvJQfOA4Wfmf/byuFGXKsX779j/?=
 =?us-ascii?Q?Q4pbK73I11CXFzUBJbNp+ga5EYpvYT+bXRcoLpbHL8KSBiTMJnnQBSgU3j8W?=
 =?us-ascii?Q?Kr1U0kF4coCpP4Io/O3y50D9ZEaYrAXf8daO8H+yxIcT3UQgsk6lyzUmfBid?=
 =?us-ascii?Q?SOyNcHdIeGf6uL+OfRMVEa/OXtxUZ57ItE6quX09/6+j0M/hV2DXAeOOV4ih?=
 =?us-ascii?Q?jV9eMoRQome9Bq+IZNIGOwwQCaDZUHvHqizI1kFL9HaND5tsTbZnbxe7pHAZ?=
 =?us-ascii?Q?c/+gbtcvSZWxsLAXt/elLF+AROqInS0SoJ4BOIINKx6e/UtuWwm96RP3r0CQ?=
 =?us-ascii?Q?IyD/9m7YX90s/6IPk/3K7rvIlLH1Ryzp3KSCc2Lyf/DJEqDOaryQByBvGs4Y?=
 =?us-ascii?Q?K05w2zBfbawMMtzKbixkWY+eSgA/ChSJbbf/fwa90YW8K1KWQO6/pSvPFHKD?=
 =?us-ascii?Q?Cu3dXWYUIlC8zwWFdiXqqvnvqkwWAd3VTkrPOrupzXk+S59b/2w24aPhL5P0?=
 =?us-ascii?Q?SsDfYmk+rwsOwHVf+IoaowvbRN5pXpeKunwyoeTYPCMgDpgbTMFVE4Ab1xe8?=
 =?us-ascii?Q?/ykNM9M45NM2yj33H3gDiElozq5A0CbUoAM8KCV/xKZUQqNy5ojAmkLOnFGg?=
 =?us-ascii?Q?IK7vDZWLQmKqVCuTJQfzoGJXKGg6vsjBazhKTH+sdIwEB6N2Cp/D+aJjDoJ3?=
 =?us-ascii?Q?x8uZM9Aj7hMK9xlTNoDFWIuFiAqjCwp3mtZq1AYrgXJi7HU9wQYNN88IStO6?=
 =?us-ascii?Q?Sdo0f1ykf3FB2st/6hAWZZm9Ttd7yntG1MYd3T4g/eBhAjzL0TGB/UeKYSKa?=
 =?us-ascii?Q?M7OpQTCitWNLVIdGeY3LkNlzI4qQbV5PkFlIvEaz97299wwRlJklktuuPyBh?=
 =?us-ascii?Q?KcInbHHIvAtJYmw0nhlLELnNBH/PSQRGV0UNIgl55Fy3XOzGLedy5b7zwOnN?=
 =?us-ascii?Q?mOrb2ijxglv0zo9P+NTVG0pT8Ha7koBRL63CSRZ62PuZ72HZ5ZnzKggP7dcn?=
 =?us-ascii?Q?RHD6SiRasdXo4M1RoSdK8qgvMKNjodjomWYq+I83uUw0aLroR2u941cB1M3y?=
 =?us-ascii?Q?uPkcUcQrv50asdx00uFU1QmaCyvjuoDOoML9qXaWFgs4+cmEPNILTRvt4G52?=
 =?us-ascii?Q?SOZO8MR0AwbS3YJZFDqTtQqaghd+IZe+QOdzbgxvXVYZQsYaoPGX081yBfCv?=
 =?us-ascii?Q?WlNLoQbmMomCA7trccDE6hfQHnFin25nixxYGX2OZ5O/hzbBXjkO7f/M8Grg?=
 =?us-ascii?Q?Aq0La23GUclx5FOJyDEum+skYvk/MG+9Eut5J5p0A/UJyx03W/KJPRTfnFQL?=
 =?us-ascii?Q?Rox+MLBZ+uX9UMnpbDKOX6aGXmyTlvmOv1GuaTcWQDS9SqPr9AA/OLqR/w+8?=
 =?us-ascii?Q?E0DixCIscwLhvndUIpinnQIegjhLiHtsUdP5jU/pAlTV73AdgHnN0I8a3qBw?=
 =?us-ascii?Q?Gy8L/OWlmGLNb2uXQ2NQVkEXFLBnuxLQbgcimsbl68tcNLWvmPWP5oHeeUcX?=
 =?us-ascii?Q?O7QIlZdQIs6fHTZeW3lPr6UJZWQ8+WvXpaw3V6DHkK1MBfk+PWCnYdGiTzE3?=
 =?us-ascii?Q?rL1OoSxRSOqqN6+TPxN1K2Enq/hR0qw=3D?=
X-Exchange-RoutingPolicyChecked: Rvt45UtLmV3rv2VpMIlgRxAwaF+/uZJXDAgITFHDj4MoFlWhgKlA1DYayyKy5WQnWKbfpkLOqUi8p0d2tc10f7HiEomFjVkuGcKJCyllftbRUNcZ/cwfJihDz2aXRQkWIVJaJi3T3ALUaxHNz3m8fkyrgQKkB5dv4FNinZWRl7XxvnwOIyg90nSsDAO7JAXMXQ+A5DcRW4JD3YzAarZnVJM/+1UvPqOTuqIWseX/gMGvsriJhstn3ZPwl+qR6LrNX7hb4Jyur/vnWwzYm5mqdOt7U0DKpsx26Qm9oBzFYxTu7s4dWQGYDQfFMjokWeWvhDVHSUDLYic06yRmluUAxg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a6702b2-c006-4905-96bb-08df605dcd6f
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 19:00:10.5956
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 04bL065u9EOJTOYkROBrDUEgrg3tl6Msd6HkqaUuiAj168fCNvQ+SeZ2kxGXnvcVL5V45iNwkzzQkpis4exPXgOArp5y1rtYQTfDhJpxbPQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB8272
X-OriginatorOrg: intel.com

On Fri, Dec 18, 2026 at 12:02:51PM -0700, Graeme Smecher wrote:
> Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
> and the NIC uses the value left by the page pool: 3712 bytes instead of
> 3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
> for the shared info, where xsk_buff_add_frag() can overwrite packet data.

I think this description is out of date now as we merged Bjorn's set where
we move the skb_shared_info storage onto xdp_rxq_info.

https://lore.kernel.org/netdev/20261210075229.2611142-5-bjorn@kernel.org/

Can you update the commit message accordingly and send v3?

pw-bot: cr

> 
> With smaller chunks or with UMEM headroom, the NIC can also write past the
> end of the chunk.
> 
> With 64K pages, chunks can be larger than what the NIC supports. Limit the
> length, as for the page pool.
> 
> Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
> bytes of UMEM headroom.
> 
> Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
> Cc: stable@vger.kernel.org
> Reported-by: Alexei Starovoitov <ast@kernel.org>
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
> AI assisted (Opus 5.5).
> 
> Independent of my other AF_XDP fixes, can be applied in any order.
> 
> v2:
> - Limit the length to what the NIC supports, for 64K pages.
> - Don't cite 4c75f44bd87d, which isn't in net.
> - Kept Aleksandr's Reviewed-by; the only code change is the limit.
> 
> v1: https://lore.kernel.org/r/20261217184937.29985-2-gsmecher@t0.technology
> 
>  drivers/net/ethernet/intel/ice/ice_base.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
> index 3c44e112acf96..9a359dcadf7be 100644
> --- a/drivers/net/ethernet/intel/ice/ice_base.c
> +++ b/drivers/net/ethernet/intel/ice/ice_base.c
> @@ -673,6 +673,10 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
>  		if (ring->xsk_pool) {
>  			u32 frag_size =
>  				xsk_pool_get_rx_frag_step(ring->xsk_pool);
> +
> +			ring->rx_buf_len =
> +				min(xsk_pool_get_rx_frame_size(ring->xsk_pool),
> +				    LIBIE_MAX_RX_BUF_LEN);
>  			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
>  						 ring->q_index,
>  						 ring->q_vector->napi.napi_id,
> 
> base-commit: 484e57d2728ce26614e362891e2567e84245eab3
> -- 
> 2.47.3
> 
> 
