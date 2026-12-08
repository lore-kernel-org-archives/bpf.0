Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796740073;
	b=0oc+c1ZAqjGLrBno4qluspLrjw4dFB+4J0bB2m8Z4UTqWOTpvAVY7JWSZMk9txlN++Hj
	 32UQ/QOM+rb67Bm6toQV2UWJyXRBJciVHW348FM29FcPsub7PiIKbChwkICuki0y/RoKN
	 P2sUANcHmszYdWMK3U/QtIZjl7wg6iHYTZv/xO3ysU5Rsz6nSASOzoLxPbslT7ryAQ/tQ
	 GWcReonhWDwcxk9dLKnKDAZtZn2k/9nURvhV9oEiWk9Ae8yqQKBztnkBAk302YJSGXlYE
	 gblI3wIcV8JQK1vsyJDPYj42N1NbCW22stn/Rx3+BQClI2GCGn2PoF3HwjC5k/jUA8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740073;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=x3YduamoM24YwVoSXjZAx4252bfDsQnREZkUUyI7f4Y=;
	b=IJ74F413Apqn5+TMpsD/BBWJM4shQdGzMCrbLiIAn0I6ZMMI/SrnHmHK3+4+hsXH/FbJ
	 BuzwdCsux/KD2wympKEuOoX0Ss+ME2fU/1PYNyD9rjycNEVcViXIOAaU24LtsrC/T4SH0
	 Gfu/P/UBuVFHJNhB75S2ptnd6WGGpDtxrNrxHyVT4S72iKpxy7fyKW8V9I8ir15vOpzAz
	 Do/m2ojI+NDyGvWyjJLoNc44Afeb7h3OZ8o4ZgjhlOHtSK3YTq39d1HqYfco8zKJvLRX6
	 OjD6oVQLlbJjpmgBRd/NqiYJSrHKzYLd9QujXji8Hr9zUoPDhb2MwgLcwKc/egU66vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RvFMk1Nd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632B6606A31D;
	Tue,  8 Dec 2026 14:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RvFMk1Nd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796740072; x=1828276072;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=x3YduamoM24YwVoSXjZAx4252bfDsQnREZkUUyI7f4Y=;
  b=RvFMk1NdEapE1po736Q28dl3C95pNuWQiE/hxwDAvCM2b+RtLfHBV1lx
   rn2qeply0Mb1xCqC2huf2d9KRCaMbDvCiGekQjk9KiyuAV3MMcLiGbfuV
   aKG3pNZ2OE7DUKLdQSgW+6AkONNo/ivypZyCkmkEKTPyYQUzTvbusQtin
   8/fplSqrSGrLtCdi8NEtL9ydO7xI6TYWJwF/hmpNxgPeBCdizECHWzK5B
   YE3W3gwbv8C/djG+bMf/ryQ59xXWJNOfXvz9rb0EN8/6IsfOhYN0IQ70a
   YKqG/+VdyV5tgdOW1SkxaDJD67wsIQSQzv3IiQHoKMkD5iQGsuv4F05G1
   A==;
X-CSE-ConnectionGUID: hGyJ1ZIuQ3WbA0529TU/5w==
X-CSE-MsgGUID: E76tTrsrTdisLbnIofRYPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5662298"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5662298"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:27:51 -0800
X-CSE-ConnectionGUID: LWZHZ2t4ReCIr3sUNCCAkw==
X-CSE-MsgGUID: IFRoq3gaQKCpMaOof1Y3Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15523276"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:27:52 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:27:51 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 06:27:51 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.32) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:27:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aagrSMmShqQtwt/sjq5Z4Yec9afLDWogpjl5U64MKiQVZcjX3X1ieJq282QR1uui2vsWpl+WghY5Zqe8IGGWl6FmVNkGxE33B36AMGUrv/PeKMI7FGbKTEZGo69alE8DnEtRQs6s46uS5MzNrgyfFOUPhotajsmYei4SBgF7xDXUPs/SaNjA/UDpV97/b9J5b1OV5o9UCjHz1SpMZFeyFclhVLlySNTIKLhJ/mjBtTrzsAQYOmVZKQf7kvwRvGeJmHHSjZ/Dz0q183PcbtppLxoO31xqPqfYPQcLN5rALYWPq+icsjDwaWerTEc06JBufIKNIRsvlVwuT9hSbeAawA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x3YduamoM24YwVoSXjZAx4252bfDsQnREZkUUyI7f4Y=;
 b=J6roR0bJOpEZZXA++9RSeGgmbW3M5AgKTayCEYeFMEcgjfVDfXpXONZXMTv/1ygoew3JFhrvk4egmPBj/kp3nckpzxCvtNUGhiz7m43Q0P41hk1JHKT55/XPxHh+uxc7yYHn9uu53MaViRU0lbUjrYwhkQioAwc7cI4rKL0o7uvK1QYmu543xVaqitzYTTEzl6ZnH1YFnwyp2D0ND/yKte3fRvZLS0MOukGLb50IHk9G/bVYSQ8FSeLaDD6zKwpinAVzlzOT4zLBbMQCLBd07HnsKIvBkSzgenmMG9bGAsw5YgTmgMWt6mG1Pn01FjnSJLDs07+mLv89nPo/nFDMuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by SJ0PR11MB5103.namprd11.prod.outlook.com (2603:10b6:a03:2d3::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:27:46 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:27:46 +0000
Message-ID: <4b581ebf-4b9d-4044-b4f4-881610ad6faa@intel.com>
Date: Tue, 8 Dec 2026 15:27:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 03/10] ice: stop the LAN Tx queues when
 ice_vsi_open() fails
To: Petr Oros <poros@redhat.com>, <netdev@vger.kernel.org>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Alexander Lobakin <aleksander.lobakin@intel.com>,
	"Alexei Starovoitov" <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, "Jesper Dangaard Brouer" <hawk@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
	Henry Tieman <henry.w.tieman@intel.com>, Anirudh Venkataramanan
	<anirudh.venkataramanan@intel.com>, Michal Swiatkowski
	<michal.swiatkowski@linux.intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>,
	Preethi Banala <preethi.banala@intel.com>, Kiran Patil
	<kiran.patil@intel.com>, Dan Nowlin <dan.nowlin@intel.com>, Stephen Hemminger
	<stephen@networkplumber.org>, <intel-wired-lan@lists.osuosl.org>,
	<linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, Alexander Nowlin
	<alexander.nowlin@intel.com>, Ivan Vecera <ivecera@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-4-poros@redhat.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <20261207102028.1027184-4-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZP195CA0023.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::12) To LV3PR11MB8508.namprd11.prod.outlook.com
 (2603:10b6:408:1b4::8)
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|SJ0PR11MB5103:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c58f99e-7ab2-4fc4-1e1f-08df55376d9c
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|261102123227099003|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: c4KEoBlHFrsAGGabVjD6Pm95tlrjUYi5zhnPsngHrk/yR5V76BsFI7KBQaHfvMPOojNSUMBnNFDgDUNoYoL5/KhuYhXhEyphsuTiDbIbyHex+Q4nrRv1682i4k3pVpBfcu1Co00D5pnMtdJYNiY4jmghhu2SUIM29fW75T8OHW+rKFNRwgWuZ9hcfxUaw0NuHtxTDeBS+sIVupPvnQf4tfqozFilEHlpVlZU1AEeulfgBqxBrRrkJXLXATdmfqZilaWJCr1MU5TzkeGfyOdpQfT/PfPJ1NiSN6YX3hWF4J5tNM/FFCV31RvrVc/q+FdmVwcDR/GIqq+PKXMwKEqW+HZn1mivAXJWuhJnaMVXDtQCvsTfNEiQDhbTwfRYDiWr5sFMtlMtZnJOnTghT0Q7Q2Us+vzfdD6YEQl/0ibra3wtebEMGnrlmGc/nGwa3Eni7wyi/EDQLaxeR87BMWT57CGYR2S/4QTUyen+oZuYygO19qoHEWbZK7lpW3daXcnt+yrWn04cNWxv3dAoUVnHpOS8fe6CMwCQ9UJH2ji1kUQbMVjgqkZg7mP75tMd8KjHNk1Tq1BJrJXO/kjqegQurr6mp++Y2VYhUplgqey2/lzmz4xfdHWvZ/ZUBJ9TzzfrHRxvlsjN03Kt8EeSx6tsnzCk63AjDy7HUetaMEPl4c0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WVJDWFRKVHk5b0FzdGY3c2g3RllNLzhORTlvWjQ1OU1sYU5md2dTZVRNcmFC?=
 =?utf-8?B?cGFmL1oycEUxZEFMVElZY1FFYXNpd2pGZE1BYXVyMitjajYvOG1wckpWMnYx?=
 =?utf-8?B?NGg5OWZ4UWo1VndsV3ovVUxuR1RMRXdpdkIzWVpZc3BXWXdOWmVBSmc0amtW?=
 =?utf-8?B?RWUwVk4weGFYMlZ0enFick1yYUdvNDBtenpVeWE5TmpEOW8xNmtYMzZTZEdp?=
 =?utf-8?B?TEN1Sy8zRVE3UTVTNFpQQWhvQ0g5b0E4a1NhZlRMQ0hSbWU3cEJiWUpPYzBm?=
 =?utf-8?B?V3JxYVJHZlBQWkdVcXNvU3JnaFpwWlNjQ0ROVUxNUFFFV0lzYmVaTGtDRTc5?=
 =?utf-8?B?dlBPYXd5R1hBbktHZVI5ZFJrSmIrNFVYRDN3L0Q0TUliZkJpa2VXTjdTSWFO?=
 =?utf-8?B?dmNXSWlVTXN3Uk5LMGpPY3NVeDFMU1B3d3VlcHliYjl6RVdFM2h6Sld2MDM1?=
 =?utf-8?B?R1dqN29QKzEvSXJJaWt4WjZzWjBUNEdJeVVMRmI2NFNlK0xOcjNOWFdFVnlw?=
 =?utf-8?B?Y0lEU1VobVFjS3VKczdsRzFIb1dWd0l2ckdFRUdrRVU3R2xyektBUnFIYUtX?=
 =?utf-8?B?ajBlQkdWRURWUUZZRk9qTWJPaEpoRVFxMG9Hd213YWdXUTJraEpxbkhXNHZR?=
 =?utf-8?B?WXcwelY2VHJTTVRyR1JpV0x2VTI2YzVOeXlIRmRkM25WQ3YwdkpiUVVJUlM1?=
 =?utf-8?B?VzZzWFhHQUNleDR5NitOV3RUWk1aK0RRQlZVWmVHaEV6L25SdGYwU1lEWkF3?=
 =?utf-8?B?b2NJWDRac3M2TVg1dEFHNjlvay9MNU5Od3h3UlhLWVkzeXJEZzJoN1poSjVo?=
 =?utf-8?B?dEtQSjNhMW5SVlM1MHFvYTlkN01GYzVOVHR3aWNLdzA4bEEyNHdFeWVUK3o2?=
 =?utf-8?B?K3kxM1hFS3RDQ1lUVXRSVlBkdGhPMytURThnL2ZRNlI2TWdob1Yya2syUXZp?=
 =?utf-8?B?dVQ3clRLTHFGUXVNb0pmTkRsZHJXU2VTS2NGUVVZM2ZtdHJObmNzTnZzSlRH?=
 =?utf-8?B?SDNvUWxpaHV5SnhmSFZ3eFdBUUZCUCs4RmVvZXhRQVBHRTRBYW4yQmRoVyt0?=
 =?utf-8?B?WlBoN2NKN3JRMHNtS05tM1VPcUc3NVlRUWZVdVp5VkJXdmQ0V1BRaDhlRC9h?=
 =?utf-8?B?ZEZyZlV4L2R4QzBtRVRBeExwT0lZazZQVzJrSUVVaGtDVlFKVTRrdmIyb2Jn?=
 =?utf-8?B?NWZBTkpmYU90bXE0QTJSOXd5bkY1TlFqQkt3TkpwbWVGTnFRK2krRGJENmM0?=
 =?utf-8?B?SXo5MjFJVkFOUGp4OWZnQy9PWlJtUGc3TVNNR3lvanNPaUw5NzZSOU5ma2dp?=
 =?utf-8?B?czIwV3V5bHZuTUZBbExMMy9ud2dTaHFkbUw2Y2V0QVZ0VlEzYm5EMmlsN3p5?=
 =?utf-8?B?dTNtUGhVU3RKalFJbnhZMnlrYUVSZHBaMW85TytoNjlkQytrclVLclcwRmxa?=
 =?utf-8?B?RXdINVNGL0xMaFhPN0RqZVExZ0Q3S095ZmxxR09xZUJoRzgvSHFIYTJQK1Uv?=
 =?utf-8?B?SmV0UmxoVjIwbjlsRmpjVzRTcStsRm1rU3BCV3hCdFdzTlFtQTh1TC9yTUtj?=
 =?utf-8?B?UWtCRzNZWFZxNU5xMDlzUDl5WWVaSHZBZWZkZ0xqSHdVajhnb2VyNGEyUmJw?=
 =?utf-8?B?SktEZWdXU0ZTVzZQNEJwcHphdG9mbjl1aVdJalpMSVF1eTdpR2d2cEZWdHhH?=
 =?utf-8?B?ZkVIOStWNjBmNXgzRE1kNnJrM1U0RVZXdkpoWjRPa3hNUkEzS3ozdnhjTGNU?=
 =?utf-8?B?T2pLVk1aMUxmVzNKZEkyYmRGY1NkeHhYeVM3SEZxRU14WWJ5Yjhab2Fmbmxl?=
 =?utf-8?B?cTU3ZWRNbE45UFhTbVJ2Mnp4bE82WDNwZkFRQVZlLzBpQUNCVkZWV3N3UFZM?=
 =?utf-8?B?UGpSeGs2VGkrZ0kwWXhzTVB4WVpFZDFEeUNpWVJHZU1OdVAra0d6a1BoRkRu?=
 =?utf-8?B?cjVmVmMvQ0czRHc3am1sSCtkTFl5RlJCSXRQOEliMXFPak0vUDd2cW1NRjl6?=
 =?utf-8?B?d3ByQ0pOMlJwS0ZwWGpGcndWY0YyZVdsczFUcDFCZWhMNXVBOGlyVExUNk1m?=
 =?utf-8?B?RExLa2h5bHJEVWdBbWNpK2dMUkgwenFvT29tcWV5ZXc5eEFuay9uem44MXRZ?=
 =?utf-8?B?eVNtdDlGSVNDQkhsL3VVbEp5N3IrZ2J0bjdWc2gxL0dGcEpUSU5PN1VvZkcz?=
 =?utf-8?B?OUFhUVRtQnkzT0JxbmpJTnNyS3Q3Z3RsVmd1cm56ZXp1Rml0UWtDdERNSklK?=
 =?utf-8?B?OFk4MjFuZlF6TU5Ua1FUSytWckZ1M3dQRmJlRGlyb0gybktpd3h0L1dNamll?=
 =?utf-8?B?OFBkMnAxV0FXQUx4b2h5czdrcVI3S2ltM0xJNnUyQTBFUFVQdXdpMGV1bVBS?=
 =?utf-8?Q?gZZJq5u4qSXpcdsE=3D?=
X-Exchange-RoutingPolicyChecked: n2n0i920B679/iZQKru9gnIpHOng4kIqpkhUHzU2xl5RuHoq/U1wJBFxaSzi/PPCoMhpkwxSi2io9essQn/xMWv7FI5p3Drx/xeJThv7i8DndgqUDicuJfAJbAGYClMXA9ZIg4XVGpnI6kYRArEw2M0j3tQpWMvdwmJtpyKNr85zIdWeJEbLaLb3gquAVZ6YuMAkuJz0S9h2w2NjpZixa0wYa0rccTXOUcnlErPJkcZFVg1uHj7hP3lzJg2f3dsIU7nwYqH4x9eieqBviSoR3E4xpVDYS82p8vwTdipYDxxOqGpmXGDdpkDacZtfUJswxjhTP7kkwNa4dLHsFOOThA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c58f99e-7ab2-4fc4-1e1f-08df55376d9c
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:27:46.3377
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j/F9FT8A3QbZMQbfDXoELq98l0qp1HYeVvbFLvJolI62h009WtlXj/Ll1M4kAjIYi29YeVXFk3zp1wRxpwAyVTeE3Q65Z92AmshbW2BxC38=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5103
X-OriginatorOrg: intel.com


>   drivers/net/ethernet/intel/ice/ice_main.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 5533f5d2a38dc2..2857f83fc5ef71 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7501,13 +7501,13 @@ int ice_vsi_open(struct ice_vsi *vsi)
>   
>   	err = ice_vsi_cfg_lan(vsi);
>   	if (err)
> -		goto err_setup_rx;
> +		goto err_stop_tx;
>   
>   	snprintf(int_name, sizeof(int_name) - 1, "%s-%s",
>   		 dev_driver_string(ice_pf_to_dev(pf)), vsi->netdev->name);
>   	err = ice_vsi_req_irq_msix(vsi, int_name);
>   	if (err)
> -		goto err_setup_rx;
> +		goto err_stop_tx;
>   
>   	if (bitmap_empty(pf->txtime_txqs, pf->max_pf_txqs))
>   		ice_vsi_cfg_netdev_tc(vsi, vsi->tc_cfg.ena_tc);
> @@ -7533,8 +7533,14 @@ int ice_vsi_open(struct ice_vsi *vsi)
>   
>   err_up_complete:
>   	ice_down(vsi);
> +	ice_vsi_free_irq(vsi);
> +	goto err_setup_rx;
>   err_set_qs:
>   	ice_vsi_free_irq(vsi);
> +err_stop_tx:
> +	ice_vsi_stop_lan_tx_rings(vsi, ICE_NO_RESET, 0);
> +	if (vsi->xdp_rings)
> +		ice_vsi_stop_xdp_tx_rings(vsi);
>   err_setup_rx:
>   	ice_vsi_free_rx_rings(vsi);
>   err_setup_tx:

we have "came from" err_ labels in this function, that is bad naming
that deserves a -next cleanup

your new "jump to" label is correctly named, but now its not easy to
tell if given label is a "came from" or "jump to"
if you will adopt a different naming style it will be still obvious
which code was fixed and which was not
(eg just "stop_tx" or some naming with an "unroll" or "out" as the
prefix)

likely not worth a repspin of the whole series just for that, so
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>

(keep the tag if you happen to rename)
