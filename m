Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407675;
	b=4fIEcb1rnllO5gR1lhYVjwSDsLsMLTw6Qy7gaG9DyHUNISf5zAyJM3S7dOkxTGb7L8G6
	 /h0YWkPYmFAldsbASi35N3Dk+Vx5Ixmos4Pd6Vy+qjLJc8F1h6Gh5ZtxHITEvcS7Qn0QP
	 AzOXrOLGQwuLMulRudOp6EhlploBUoQ+eaqsz02CHauHq3tUfr3O0VLWKp/BgsbuE5fzv
	 SSKEQtCg+8jPF6p5O7dzO8Onq3FobijbvicNMoi05SrJzlyije0geNMAh9l712cMbAhp8
	 gPd0E2M8BwKcYjXt/YKLd5fFHxmFwhz9dIW6yLfUE2ofJjhiIvWjUYf0uw51l3X1Zzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407675;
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
	bh=MJyG9FJ2zYvgpIKGP5+cUJOg8jc02W1o90Ruyj6qOos=;
	b=JGd8fBAxetxbD/yAeytJigjQLtP8QZqLsy0qMMAKkj4cCpvim6RnjSMu7iyonUCs8EXq
	 HOQepH5t1rohnvPS3ZnvI3sR7GisO3wwG99E87z64q6Lgkb3PIEwZAf8VAjGFQG6iBQru
	 9kzRxHX1KWFDT7m1LtuceBsy3is52On0zI2pbOsUg3JAhFHgBLrfiOmRCXTK9mxzVHYZI
	 gAalBBySR/3TRml+O+KSYDCsTYt1qW95WS/a0e4MN5CdR7EqZifKcmt1xTMKNHvq4U/yV
	 3ZCY13IzRy5EPv4wUjXlXQcQKMLWSFyYOGx8iRTt+EZDw5i4QR216XGj7wgLlVcw/lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YpS7kd5r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A86606A32F;
	Fri,  4 Dec 2026 18:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A86606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YpS7kd5r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796407675; x=1827943675;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=MJyG9FJ2zYvgpIKGP5+cUJOg8jc02W1o90Ruyj6qOos=;
  b=YpS7kd5rXU+bvCXuWLtLuwqb3ECWjwRb183py7xMhxdEaGBYJ5CEWoXF
   ToOCBpXbl9GeXm9K01FSTqHpVYZChm+k1fE/gTtvsTSCKgcBuIlzYADCm
   l76+kOLAzCMdVa+JsJo6ck/Xf9FTXFYnCm0kxdGTJO2OGHdYXY+5eQUYk
   rcQLC5whN+U30NR4+cQHz/Gdg3KPvbfHgLYrUG+HfgJwd88qOlw3n4p6D
   v4KfIRIgiwXabE8FCC8KCwMoabKTb7EazW0jA8uQT2BBdUmWDokrso/IF
   kpVhVcKUZgU36BWN1MwamDl94+ohwT4DYkP3FYI6wulVTBq7QzZ7IBeQv
   Q==;
X-CSE-ConnectionGUID: zD9AeuObQ9WLPwps2LpJIw==
X-CSE-MsgGUID: 9PNI0be6Rvu/v2Aiefr63w==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5397678"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5397678"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:07:53 -0800
X-CSE-ConnectionGUID: UWZxmyAsSP+AZc+k7NlnsQ==
X-CSE-MsgGUID: VWPGh4Z3T3+axJ7F6dE5qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14429764"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:07:53 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:07:52 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:07:52 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.70)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:07:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ca8/PHHRbdeYqUvEWxLzLzE2SpovM+kayU/l+ptgIgTO13MmvPpBka5lHrMRrdpF6d47AN3kRNJNHatEb/EFegIgDqEYPd6mwXJjJmawipW/AMK/ifPeIpjBwuSq7eGQR6RUbEdMyr9L9vrHVAA57dBw3afBq/eZ9KCpIW2PJENPcNAAl76SNPvxfiWwBozEVEgxbuLAjMVw0etYbesmot636QlHRuF8onRS0EqLREH1awCA+wAn2McbyNX9Fte9sSXc6UBZmDuMGGkzGCr7tqaaAS4AvxAp8T9eV2rasUXTGohYaZr1ret8YGjpexu/OqDzfczSmKYDQRSKuAYldQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MJyG9FJ2zYvgpIKGP5+cUJOg8jc02W1o90Ruyj6qOos=;
 b=j6cP8LBirwCsVmVNp/yA5oZ4Er8skjWRaI3YTO1pWj5sLMsGDyt4sVeYYlLoolQ11OXcI5RSx51SsIOsexB+Yb1e2bpi4bR1yH2ODaefHEudaLnEbPJHzWxy5smEdgJzpxSiFz4AxudgjQJAUJeMX7ADvlpjLB+/Xn+3xuman4QM/4UDusu6umc6ejgtxPlctMEczWTEOo2OEIOfuUC1r8f6IbMz3p9hsC05dl9q81ZqmwjuAifWqtSV8jEMIUT5ATAaWYsPvcbMxIVvDQNlzDbfKGlZiZYCRV78q1dEE8lXrRl1Y8ef8aM/StHeB7WhuLgb+M/ZYqU1pgr5ccn+9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by DS4PPFCECA32305.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::51) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 18:07:45 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:07:45 +0000
Date: Fri, 4 Dec 2026 19:07:31 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Amaan Cheval <amaan.cheval@gmail.com>
CC: <netdev@vger.kernel.org>, <joshwash@google.com>, <hramamurthy@google.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <ast@kernel.org>,
	<daniel@iogearbox.net>, <hawk@kernel.org>, <john.fastabend@gmail.com>,
	<sdf@fomichev.me>, <bpf@vger.kernel.org>, <willemb@google.com>,
	<jeroendb@google.com>, <pkaligineedi@google.com>, <nktgrg@google.com>,
	<jordanrhee@google.com>, <przemyslaw.kitszel@intel.com>,
	<debarghyak@google.com>, <treapking@google.com>, <magnus.karlsson@intel.com>,
	<horms@kernel.org>, <michal.kubiak@intel.com>, <anthony.l.nguyen@intel.com>,
	<aleksander.lobakin@intel.com>, <stable@vger.kernel.org>
Subject: Re: [PATCH net v2 2/2] xsk: initialize the struct netdev_bpf passed
 to ndo_bpf
Message-ID: <axMBY15TUctF2Dvz@boxer>
References: <20261204062857.730993-1-amaan.cheval@gmail.com>
 <20261204062857.730993-3-amaan.cheval@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204062857.730993-3-amaan.cheval@gmail.com>
X-ClientProxiedBy: TL2P290CA0016.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::18) To LV2PR11MB868673.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|DS4PPFCECA32305:EE_
X-MS-Office365-Filtering-Correlation-Id: 8abb496c-2aff-400e-34b6-08df52317f40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|4143699003|22082099003|18002099003|6133799003|11063799006|261026121527099003|10067099003|56012099006|261028144727099003|261021121427099003|261026140227099003|261102123227099003|5023799004|261022075727099003|261102130727099003|261009223027099003|261021135927099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: bTHtEZPczHLFGkgClyMkrdVJOciNz+91iWc1xsTFodZEVI+Hpry9i8K7q1cbRP1t3GDN6h8CWoCmxepHkeSkQtiaW5iosyBqVOuNgSzHGfS6OctKWEbtHlBtmQb6+WpiOKMELqQBapzgWYHheB6xhLNNMTsHjn90W5ZWV9YzTmch1X9s60mheN7q3MYxeeOqhfwylWjMyDZRXAo9YEFiOOq2YO0KX5nXAerJHTUf2L83v6P8kBxDaFSu1EtChq/Ujd3j8+tH6TsK3Fz1CmNj0/budEMKtWxzfeXV1yIApsMPOuIfdJuPdKNyW3IILuScXv3N1hk8TsQ7ce06xqcWWmnzfz4XXPlcBQuIwlmtDA+eTWJmhcpspKYYPPy+mopP5pOPztkqhk8LpDknL8cuzif67qaElf5RJhax9qBfb1LHlDRfe9hx1vPyoh9AohIKvb3jcghEPWUUmP5YHt/J29G4+bBHvlXcmG39EZ7h07TsdNPj5YciKL3zdY3USQ7UNq1UeB8VrGQOqx0qpU136gCkHxz6PEyMD1KLctxUCbCysRJzyIZGFxZbwUroiEAbmc45gYR2GDhOe9SoCYi1E3EHRuwkIS50pPi0FG2TVNzONQMhD7UFKmW42OO7ici232E42m75qq/olSjSm4Xvef76XMALtk+kFbPCd1B63wA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(4143699003)(22082099003)(18002099003)(6133799003)(11063799006)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(5023799004)(261022075727099003)(261102130727099003)(261009223027099003)(261021135927099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LvbAISjN8uZQPYZUdA8cW5hm8C8ByfrHLNWRzjAKw5f1S0TG/PlNX+39+QFr?=
 =?us-ascii?Q?WXsmVXWtJ/XM/cyYmNq3bv/XghYCWIKS7DRHTPjzl+SsjvnV+7IIrz1Z1oKs?=
 =?us-ascii?Q?McHJN4SF3XZqpDARM0/9qX50u89V8IWCq2+n3TY/AtmRYNmhDiVyM32T308W?=
 =?us-ascii?Q?ZsosQ2QS1Tr70BlM3mgfEA0sdz1MKVfuQ/GG7s4LNpc3vKCph5S5N798H4aR?=
 =?us-ascii?Q?JumAtRaDus/0RAxf1hJ7ZMxBs+CEkP1GyYt+R89DPcAeMILgPF9KvRsVKjtO?=
 =?us-ascii?Q?eBrcoHBxdwEZ5gv5E0pN4DyUAf9dUMbpcFFgNpjF6r7LiNi7WecOg5F1t08N?=
 =?us-ascii?Q?3CYo1rtYs5sDzTw8el7zhlx1OkfnFz+VNYkucIrfk5GrT7PuyiahVscEcPGZ?=
 =?us-ascii?Q?EWkzjCA8VqrBDvc+QnO4QcfRAG49Uocq5SdriKpYDEplqjrx+JpG8/p/PXAK?=
 =?us-ascii?Q?bjv5u6B/C/u7v3VndVATgLwPdg7AJpESv+lxRDr2QWDm4RAp54mj86xPDdDf?=
 =?us-ascii?Q?63Vh8IDDiqKRxMHNnX95rc2WSuWk4SodjUEPnb1upWqJbeT1iR7aHnzvS5/P?=
 =?us-ascii?Q?Pt08yUXr8xEMU/1HKGF5HQMja2Ufy/aF/VIYa9AJEkHdvYWUcEUzThvoZbNl?=
 =?us-ascii?Q?QEg/rajJYGoX9nJAeXxmytBUrzsgP8yY8UmUBW28yOAtyQv1KSOBcuoSC55+?=
 =?us-ascii?Q?OYj80Z6M9iqlfZcE44cupC0SInlv4aJ0xZnAcg9K1lrlU0mOhA4Mk97OHnad?=
 =?us-ascii?Q?jK/LHrI6TQxJC/dSlHP4mG+607Z+Juak0FCcr/5E6WGbYbumUCUA1Smbzl4e?=
 =?us-ascii?Q?VOzihC0RIF7HBpKdiBjusl3vezjCViTMpCUEb+Lrgee+kJuPbxZpQrGqFyXX?=
 =?us-ascii?Q?xCZfUgejW8IqO1yijWqs6LBZ0CbnW0hdDm2dUZewOsNEkgVXSjU4CPU5sSgw?=
 =?us-ascii?Q?rZzei8zq+Cs8Z44BcOItTvI1eahFtcPGnE2EI+uZtAIdMTxDsmOVgwKHu1SD?=
 =?us-ascii?Q?rJQPHr0cEFG7yL1d0dBoXUf+KsD0N/vlr7fo7aoAk9wLXmJvfukNv7km6t2A?=
 =?us-ascii?Q?fXpqVojFE6zfnBnmpT1mp+KXmMDYO4mTqJUbjbvyjmNSbVoWQUUdHy46nvqM?=
 =?us-ascii?Q?8m3PiD/LM6uWmzYVr7s/z/d2xY+ASHhpTJBwnJJVxK2ijEEXjT5p8TmUTcfJ?=
 =?us-ascii?Q?5c7eaYieQSyRKOZ5c83TbG7y5iiL1dsPqpagvUQbsypbTScGbFKaXYLi2yDx?=
 =?us-ascii?Q?ENjpjwIPZrbWThzh/JrJM8IrcgxEpr4Yh0m3DMc8b1Kez756E5LWqmK+OEqB?=
 =?us-ascii?Q?QHzA5q6jZNLZUcHSmZ262he+Tqimiwip7uCPqNxWqo6fiIsjppWaHx4jxYy7?=
 =?us-ascii?Q?OntSvu6MNCsyXiTUTRCTF5jrwG2rJWnmPQdRUIwwjcVpPfn/xEcpbzQKai54?=
 =?us-ascii?Q?4n6KHXuKndytfRz35gvXAKqGkj//A/W6QsJewaFTf6naFhkW7zZQIlaKgvUa?=
 =?us-ascii?Q?eTG5IJ4Y7bqrm3HVY51C70H51SYBELGB9dqU4DPD4Dr9F6WnNYUFL36D9Rum?=
 =?us-ascii?Q?b1scSOdxjMrUrOMRtWyqBtl9AoZ9tBC49beO2ubF6t4JWOfxw3qRvaJbGv4F?=
 =?us-ascii?Q?pptEqShix16J23WXt2+BTB9w9XdDw+sv30Rj/kiHMOx2AsOfmO5i7PnXHQJI?=
 =?us-ascii?Q?evUhhwHPjLTEe6fC2wMZPphJfM+uwrBtCKUpS9SfkQKrwlQk3MXQqmv8S8t/?=
 =?us-ascii?Q?M9cgC/a+PfRjZtRStMVBjnMxc2n1K1U=3D?=
X-Exchange-RoutingPolicyChecked: NYEFv80bcg3KgYnwXPdgqYs7X9Hyv01Yhay6zOJDPxmFQnTHw32jFR0x2/EP4aT0edQjXL5oOXf6vjgPY10yAoIME2NfD58WbCOuk7/pedOB2VJTG7qs3XZCcpOElD1keOwfxWwFp2hrp9GG4HDpRqK0gV7RcxKqkZQmPzVTboHzIcs9jeV1KqbXBtTFmySxAOkdgSgz2uEsswvmw89fp+IclU/nu6ulUKV+k6a/7wjxqSwf5gr2Wj1k/gepOmmXsgZWCLH7k5E3cSt8idLEddR3bHCsjXxSZD0qOsFt6uX46hG+gt3Ew9nxWm9LBNA9hswthkKjY7FRp2MiEZXdXA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8abb496c-2aff-400e-34b6-08df52317f40
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:07:45.3550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VfZDgaD3acPkomNt8jaiYOflWgzI7MF56SxvxtUylishGcu01twNOLTG4W8YGJ8L5wXmvBx72H+VJtIkpiihS7Rm9PFMMw3F/8SbZRmkPqQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFCECA32305
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 11:58:57AM +0530, Amaan Cheval wrote:
> xp_assign_dev() and xp_disable_drv_zc() declare a struct netdev_bpf on
> the stack, set command, xsk.pool and xsk.queue_id, and pass it to the
> driver's ndo_bpf. Nothing else in the struct is initialized. That
> includes extack, which belongs to the XDP_SETUP_PROG member of the
> union and lies past the end of the xsk member, so a driver that reads
> xdp->extack on this path gets whatever was on the stack.
> 
> gve and idpf read it. Since commit 091a3b6ff2b9 ("gve: Use extack to
> log xdp config verification errors") gve_xdp() passes xdp->extack to
> gve_verify_xdp_configuration() on the pool path, and that function
> stores an error message through it whenever the configuration is
> refused, for example when a zero-copy socket is bound while the RX and
> TX queue counts do not allow XDP. Since commit 3d57b2c00f09 ("idpf: add
> XSk pool initialization") idpf_xsk_pool_setup() passes it to
> NL_SET_ERR_MSG_FMT_MOD() on its error paths. With
> CONFIG_INIT_STACK_ALL_ZERO the pointer is NULL and the message is
> skipped; otherwise the driver writes to wherever the uninitialized
> pointer points.
> 
> Initialize the struct in both functions, so that extack is NULL on this
> path for every driver. dev_xdp_install() already clears the struct it
> passes to ndo_bpf with memset(), and the BPF offload code uses an empty
> initializer.
> 
> This was discovered by an AI code review agent reading gve_xdp() while
> preparing "gve: do not verify the XDP configuration on program or pool
> removal". It was reproduced on gve, with that fix applied, on gVNIC in
> GQI-QPL mode (GCE n2-standard-4) on net at
> commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4
> segments on IPv6 listeners"), built with
> CONFIG_INIT_STACK_ALL_PATTERN, by binding a zero-copy AF_XDP socket at
> the default queue counts and MTU 1460 with repro/xsk/xsk_trigger.c from
> the Link below:
> 
>   # ./xsk_trigger eth0 0
> 
>   Oops: general protection fault, probably for non-canonical address 0xfefefefefefefefe: 0000 [#1] SMP NOPTI
>   RIP: 0010:gve_verify_xdp_configuration.cold+0x1d/0x2e [gve]
>   Call Trace:
>    gve_xdp+0x47/0x4d0 [gve]
>    xp_assign_dev+0x2c8/0x350
>    xsk_bind+0x1ba/0x4e0
> 
> With this patch the same bind is refused with -EINVAL and no fault.
> The idpf case was found by reading the code and was not run.
> 
> Link: https://github.com/AmaanC/sticky-xdp
> Fixes: 3d57b2c00f09 ("idpf: add XSk pool initialization")
> Fixes: 091a3b6ff2b9 ("gve: Use extack to log xdp config verification errors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>

Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

> ---
> v2: new; replaces "gve: do not pass extack to the XDP check on XSK pool
>     setup" from v1, as Maciej asked.
> 
>  net/xdp/xsk_buff_pool.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
> index 5ec092f7cb6f..ac2a188b2839 100644
> --- a/net/xdp/xsk_buff_pool.c
> +++ b/net/xdp/xsk_buff_pool.c
> @@ -144,7 +144,7 @@ EXPORT_SYMBOL(xp_fill_cb);
>  
>  static void xp_disable_drv_zc(struct xsk_buff_pool *pool)
>  {
> -	struct netdev_bpf bpf;
> +	struct netdev_bpf bpf = {};
>  	int err;
>  
>  	ASSERT_RTNL();
> @@ -169,7 +169,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>  	u8 umem_flags = pool->umem->flags;
>  	bool mbuf = flags & XDP_USE_SG;
>  	bool force_zc, force_copy;
> -	struct netdev_bpf bpf;
> +	struct netdev_bpf bpf = {};
>  	u32 frame_size;
>  	int err = 0;
>  
> -- 
> 2.47.3
> 
> 
