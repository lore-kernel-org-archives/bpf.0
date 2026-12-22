Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797953239;
	b=wjJ2d4NBJ/90yiPbOi2caWSj9ztTnnUJYc2j9G+lHXNfAiFl4KXNXZiklgeicXJ6VfZu
	 Og435lAAeYLb6w+tyjFK/Su+I8H90b0Ezuvfl1wx9bTFJ5FLrw9ZGZyp2RLnBihufswL9
	 DaV6darTR/PqXMfqgzRztagTjP4nZj5zCdiqeqnhKE5WzMz4WfzMjgaDJLN747tBBh1s1
	 AQq4fW5MoSBHtcU4bxg2ukTQ4feDPS0JNGMFGtFpbXc5SJDc8BMaazw7wXebmEWRnqjlF
	 eZSs/TnYJk8Pdss5GFnl0JWIME620TnkWH7fQN/+WhaE7IeA8+0IDyj/B2qZ6JNjF3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953239;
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
	bh=uC9Bi+QaQOqiwkMxD5RasqYaV7gHUobgHqtWyn1RDbc=;
	b=zDFfDkeUqbQpnztjP5BDFpxvbmzQIVA5UvHqblVl5r8DTEB48834E4WnZFaPf6bVdl2X
	 1cJ19epIA3Srg4KMBEWJ6yb/XbuGmY8Hm1+P85TzZcZhgmwHKCzA5DtXQ9H4zJTvdkeRa
	 Hu7wwubstNQd1yBgX1YcIi3Ef4YxZE5BA/pP/5ScNnwZBtqM1xGhyMzE92ANqxQzXDvH8
	 A/03Q9DkpHZ8jEguvgrYaU0skPemObw6+M7zr0JC1bdBMe64mQp+opvMsDqjYW6NN0ID7
	 KCT5LA/gFBpE+5qduKpoQsCdywICa0118LNMvt7/lYgajPy7yMJYL1sJsy6DvPSpR4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbVkc4fZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11941606A334;
	Tue, 22 Dec 2026 15:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11941606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbVkc4fZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797953239; x=1829489239;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=uC9Bi+QaQOqiwkMxD5RasqYaV7gHUobgHqtWyn1RDbc=;
  b=lbVkc4fZxr5TXN3S4Qq2rzN8/H4JCwnFowk1+5bxYkRCHVqwzvDfoBC3
   pCmULbjtjwCUtsqbiqPasenhW6uzWiAtIUPUCnKZlRhCPws3BB6S+HSfC
   2QufkXua4qTnoiSzNV/YkD/ECtBb4dbTPEPBOlKE4eaDZpNHmRHdU4A6s
   Weq8G6yVMoaWTN5gIIsccOpOxjqB7b4zOmEBqXgibxHPaQG+9vZQ08EfR
   GPACcUqGrTFZk/g5pqE0czxmHgRY1LOtma5vdwhN53tzUBSKcO+KMX2Ba
   uyxEtWm19sNAdveTC0Aa9kC953g8U5n1+WBgByv90nDckXetDXCkHOwy5
   Q==;
X-CSE-ConnectionGUID: mAwLkekeT/mrefhQc9/ZgA==
X-CSE-MsgGUID: 8FICMXtuT2CnXNHj3iKRiA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7087148"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7087148"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:27:19 -0800
X-CSE-ConnectionGUID: B4EmB0G3RVSepgGrtqJuig==
X-CSE-MsgGUID: hQ1FrMOVTGqKpvBU4uixsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19779896"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:27:19 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:27:17 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 07:27:17 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:27:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VTsdvtaxZixEG8yE7dQP0ZEctLi3tVckFG8HdP83orvho4M0S2mZe4wGuv93ldvOW3jMpP0Ekmb3WeNds+Qc+3RTZUa3X1ifRGcmvBhXqHgJ+J5Y1AVJCF1hO1eeWehPJQjoHtlDTAw48r24Cv4jAwu2Cf1WvHKKvV9+au3CioYwSDouecSJkmNT4k/P//EOR2kFy7eqSEc++ZocIFH5gEc+6sFg8xoeqHCEEw1HrpmKfW7BRe40YOpM/PsbitBNJ+MFT5c2NjbKgsFws71KBnc5PPnUAABQkaQeyd+9MDoE81yboP/Iuv3ejEmiIgGRjNGBKtC1zfDr+RfhfYjNuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uC9Bi+QaQOqiwkMxD5RasqYaV7gHUobgHqtWyn1RDbc=;
 b=uXl/P2Wqdnra57OmKeSGBE191U9l84PQ6q3ikw7NSUeXG76uSw20qYZc7Pr76FZ67EvZrMBeOtGjviJCM0OS+mYktZ1z/bwoQN9ChB6D5x8XrGC/2sxxyNWD9SAricAJkMINPWWoffrvJbK5qintO1+pcCE62E3cJ/PGsLbHO0KA6NZTEt04VyWdioBXRigBLD/wQHLdsv90K8Z0h8QD4PbdA/op6XmV105N3O3rNK2tavS1PVcyaQ2EW0DM0RHBuPj8dIiAecnfO9AqDC3y5EcA1KaOlXR9PqidHj/H//IffJdMHz+HdxCUzjSaG4/P+4MdkfItGw9h8aglULmsGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by SN7PR11MB8068.namprd11.prod.outlook.com
 (2603:10b6:806:2e9::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:27:14 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 15:27:13 +0000
Date: Tue, 22 Dec 2026 16:27:02 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, "John
 Fastabend" <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
	Michal Kubiak <michal.kubiak@intel.com>, "moderated list:INTEL ETHERNET ICE
 DRIVER" <intel-wired-lan@lists.osuosl.org>, "open list:NETWORKING DRIVERS"
	<netdev@vger.kernel.org>, "open list:XDP (eXpress Data
 Path):Keyword:(?:b|_)xdp(?:b|_)" <bpf@vger.kernel.org>
Subject: Re: [PATCH net] ice: unmap the fragments of redirected XDP frames
Message-ID: <ayqWxlmpOitd3aXU@boxer>
References: <20261218102918.88855-1-fourier.thomas@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218102918.88855-1-fourier.thomas@gmail.com>
X-ClientProxiedBy: DUZPR01CA0112.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::11) To LV2PR11MB868673.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|SN7PR11MB8068:EE_
X-MS-Office365-Filtering-Correlation-Id: 925c0ab8-b3cb-4b0a-49a2-08df60400de8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|22082099003|18002099003|261009223027099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: kzUak/p8JczOJvCmO+s5Fs6K/ZHCfGTLhBK2aXQ/18bCncO4C2yRy6TxcQkDb4UlzQLNsEvVLG9SKlNQtOe6QMWaWi4zVgRTPGuL6URL07p8A7iTpsqcTqV6j+2RHYBkmUV98OB1FC/s8A2IawMgS5M1ONwt+WrQy6kzWzamErfm1BxMUYNfVFJtytrT0iW8gu5mtanCHCnzVp5mXCggMVdgBMWeGrZTS8jZdEwzXe5UaVOc9DSnd7aci7qANkhNmhJPe/fuSj9TVDMHadkFa2IzHEB4C9p0j9dlys8r+0t5iWozKNBXbpUl1mt4bdbZK5+JBlwJJjRfkVRSfJJJAIjoWLsiX2gFu37PPRzZrVGUN70ugHEuDyNIjL4WcpQ77Qr21nqV1/HPyGWmh0oC7JBTFbQ6v1caiW9GF2XTdF3IrTfcrBTKjDPEUN0mVHKwzCr+s0ELiCVXP8Q5pP43mrqwjMgpnKa23NnipnCIbyfQivUPxRr+rSrz9smiJcOQKFGmRY7Z7fiEI2ivduse+KCQNfplxwy2xdxL2AMFOAC/E1/iC919Avt86rzLJLrGd0/NF9zjUb4QQpxaNvucWf2J69MBRkWWTDP/JnCxzjdVulfGxlwLEaNzVxFlUryjbNEO1KW4g7T8BR9Sd3RdQFKtyxpPTbB7VvI0A3Wripw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dfkraZZlN/U4V07DfvaM95r9PrF7Y1hHNBQ9tfo0KPzdWeOFzQgjP1Ei/0I5?=
 =?us-ascii?Q?MEEA/aU1PCKUsU/9TO2qTLY2qLbDX3SCOxy9zZY6GP+X+vjYKZiCfh29+Q29?=
 =?us-ascii?Q?BE/mSGyFNGnY2fjYNV9TJdH7/iY/kVucowY4Ikcxy0C507BAGG3LGMG8fjq7?=
 =?us-ascii?Q?weur+gBIgkbQrG71PqZnoarIgA3sK08OmzcNBlm7/cOH7Tnt96e49b7xASRp?=
 =?us-ascii?Q?IcDC6efcUByoXDW2ZG/KLUAzGA6K4QbMfnbVsVNq+7bocdYRN01/3vd6VbA/?=
 =?us-ascii?Q?53ofLtjxQcX0KgITC2onHVBWbamRV6mvGtdkkP2q6VA99dHlVSIAtESRfA2W?=
 =?us-ascii?Q?gzRV0eWsvxQ95nutNc/F2dCETUWnu3nAhbhj0rHHoXL1HIUxEPJkIDxLgIjk?=
 =?us-ascii?Q?vk7hY5+weLEvaPZfJ9Rt4LbOMwALlVAc8FMqwCMCeZMuLbh2Egyq3gj052Eb?=
 =?us-ascii?Q?0IrCtFUibWgIBiBjJfN/cYKzNjaR1sCCJaak/nfyMx3yREvSaDv7K6WV9DHw?=
 =?us-ascii?Q?vVQWYz0vkuBS5EVnCGlhzjv9Zu5t7z9oEqYI3ZtNHZTlEHCIs1AO3I7Qvskh?=
 =?us-ascii?Q?I9dVunqQpN4oTfdIuqxgMOGQ647pjOMmq5djAK6LjhnYvV6rXu5GYHM9VPJw?=
 =?us-ascii?Q?60EChlO8O7T7eCznQQLEI0VvNJDddONfhB8aTxABAAlQzx6n3e6yaPWTXvs7?=
 =?us-ascii?Q?FewBv9MsqyCYz6D4rc62h5nOVHbWxfWj8BHHhDNN36j3KphRgw8x/FKL2bQ7?=
 =?us-ascii?Q?RklLU9E5/fJ9Q8c+YnhCFyrK1x7WS0I67IP503nFai27uxWY+qvNDNXNQ8tg?=
 =?us-ascii?Q?tC87DoeUWtjEm/xCZy7YVpfeOf+/+9+G2QYUs6anAloSxxLPi3Xy+h7bO8I/?=
 =?us-ascii?Q?XCq869WyoaJsbNf4n62h+C+hWP/9ppiYDuKevRbjil8BseGti4oA198hmg+G?=
 =?us-ascii?Q?S17ti66hB3zdv2tiLkp8JB+BtcOL32F2JZp6QtQS8Lq8TVLlPGuFBlax6cWH?=
 =?us-ascii?Q?lnojAsRkF7SQUfPjiaiiUaBMvhrZJZUuLFfEv6KvrkBA3jL6/TW6iM7kUjvl?=
 =?us-ascii?Q?SLXXkGvQdDHphesW6dqCmoLfH/1/lGiqkF+85Y5+FczuwMmSjQZ2rty8VtXp?=
 =?us-ascii?Q?GMt5uu2fhfYwS7eLrxfAWBWQB6MwOrclnd0/K9CIRvq0BbeavHCE4DHU/eCt?=
 =?us-ascii?Q?luNmWXi0eD8Jtqx4+0lbGDwQ9SCUw3hJLkYS/QtKvG8LveO2K0UXstIkXfHA?=
 =?us-ascii?Q?JGTwfBN1t13xDNJuTdCWYApNAvX7RORYGN1NZb3HYifq2SLZ/Vt33x6BKZ1j?=
 =?us-ascii?Q?z998RR1Kh2Gjc5S9AnjVxfubUCOa3V+V2bw8IL1g2GgHk/wFQPC+HP7/GXuv?=
 =?us-ascii?Q?+4Jf8QuMfuh7OKK7KHyi91W9n5Utfu+MX7huI65AVLu5cgWdJw6TKDMrRdn0?=
 =?us-ascii?Q?mvgMkBQVB2dLQQxT1Zmn9eEjqV9tt7J5meJ7NlbUwEpFMIVLqJQqHQ/J3iZj?=
 =?us-ascii?Q?YJeEkSP58SZH6EYpC784Dp1wlr9yc1vEyiuWa7owxcowALIQit3LZ9xpTGPT?=
 =?us-ascii?Q?vSJdrVrqyoWye0yPGsO/mS/V1dSX/BERvmshvTuOHap0VOqgUnJ3P1W4hYhu?=
 =?us-ascii?Q?aWm1TYkyi0+in8BcJN4wlvmoAgj/IN3bqSQijGUiFdJ7EWObW/DfisMST/ao?=
 =?us-ascii?Q?HxcStWzIylykCQ5mgIZkPIJU4M6YAq0u1yjZ+drFkJN7Ch2FzgV4hweHoPmQ?=
 =?us-ascii?Q?XBCVvSN0kowo6l2lKv2fXpyiuAkd6d0=3D?=
X-Exchange-RoutingPolicyChecked: kYzUysUa3f9rs+lg9pHnmf8IQA/TR95V19o4i6J1bQhnJtF055G6ep0OgQ+R+3FECYYB9Bu6uUHIj5px2KQGRCao6XVZ78j/XZ6ZijHEwVMmTEuNhmBXBOYIOBTuwsSKykd++hWk0lEnrfid8ZFK8avs6mzlwY29bwtmhfpTULQ9IVAXXfQbsMnuLH7Oxn6IjguIZJWV4zlYIesVC1yNCBSYG5j9iZpOZ3F2lfL03A53rGUtVUtiC9j+1FjR+w45//csOubr+p0vP8MmE9cZHBOWHlbFzdgEWjDkP6lT/m8luBnqZa0kWrViEUV5EhSzLvi+9QIY+DuImgnATzglzA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 925c0ab8-b3cb-4b0a-49a2-08df60400de8
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:27:13.8305
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DiMmIL4Mh/hHRlkFsIL+HUK9E9qvBKFd4B0edyxeBI4lPNNmzwJoO5Nl8Wjzx/Nnuebhc2gCnJdurvk0KwXcYmlR3xeKsvfE8qsc4vOwPlM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8068
X-OriginatorOrg: intel.com

On Fri, Dec 18, 2026 at 11:29:16AM +0100, Thomas Fourier wrote:
> The fragments of the frames sent by ice_xdp_xmit() are mapped with
> dma_map_single() and marked ICE_TX_BUF_FRAG, but ice_clean_xdp_tx_buf()
> only unmaps the ICE_TX_BUF_XDP_XMIT buffers, i.e. the head. Possible DMA
> mapping leak in ice_clean_xdp_tx_buf().
> 
> Add the ICE_TX_BUF_FRAG case when unmapping.
> 
> Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>

Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

> ---
>  drivers/net/ethernet/intel/ice/ice_txrx_lib.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
> index e695a664e53d..9f8fe10399e6 100644
> --- a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
> @@ -280,6 +280,10 @@ ice_clean_xdp_tx_buf(struct device *dev, struct ice_tx_buf *tx_buf,
>  				 dma_unmap_len(tx_buf, len), DMA_TO_DEVICE);
>  		xdp_return_frame_bulk(tx_buf->xdpf, bq);
>  		break;
> +	case ICE_TX_BUF_FRAG:
> +		dma_unmap_single(dev, dma_unmap_addr(tx_buf, dma),
> +				 dma_unmap_len(tx_buf, len), DMA_TO_DEVICE);
> +		break;
>  	}
>  
>  	dma_unmap_len_set(tx_buf, len, 0);
> -- 
> 2.53.0
> 
