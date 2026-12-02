Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796253461;
	b=qPXMooy54IcPi2kkvMRazJsf3oAA96Qw7X0WNulFKp9hggSnDFEcaEPaIVpB8xZ4qkHH
	 7gw7av4fDNtU85YGKQJqCTLGXxwsWKo8lZCcGzEcvNc5wr1oAlaMvfnQQ2GJGtkpnyMxi
	 BTbLIT966gw9s1M+EyG/RhAYLbOBYmQnw/YKhqFZmKXib44CqrghbH3J2SBjVUfwvWnt/
	 4uHd+pEVIqA9eSVmtR4RX6E1o/xicY2hBRAUYX/SVTfgzYPCIRDHwT7VP/HBdI2/tHol3
	 LlHd8qTLcTFgVAVYFDFrX0Z1sfiDQdlrb8Z1c/Hos6I9VyQKqfue3yG4ZPWVnkbL2nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253461;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=chUa1J96jtRuZKRy726NVDHNUbB3gaLCgm8Md8usN14=;
	b=tKFcVLcZp/XO2Epd8mLhZzGOzLpCdOU4dLCL+qA8BPHlVoAD4IKmiC8MGXWmEq6et9Nb
	 0+bpc/y4STKWzo1QF9mxw1AG4tYhqvj267gJIBnc0zIyIBj/SvwrkqLMG+GJzdrl117Dh
	 L1HPzDi6Mq50kpeHF+er6fr3o6+/LDNFtbcTWH+g02WK4tBwc2+bAB9FZiE+Uu841QqD5
	 dd/CCcmG4AMqeC+739t7Bc55FfGi4D7TuJG+umoUGKcxFdvuB0LJ5NXbytU4/y/LHIDQw
	 rs2z6YH1UvLSbA6OEjPgYnMTCmiGGMazUON0fpkPZPefvac6Af450nDUK/1Fyk19WEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GZ9WtJIr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5E4606A322;
	Wed,  2 Dec 2026 23:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GZ9WtJIr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796253461; x=1827789461;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=chUa1J96jtRuZKRy726NVDHNUbB3gaLCgm8Md8usN14=;
  b=GZ9WtJIrUR2FMDRfzuu8gQo5c1nVjS/KDaEGB41+HFAJFx/OlWxoy3RC
   jtcqHYvyGykKKkqNmOWavjzyFhWsUFUmGEjJvrbZB/36d1Trdk84zuJQ2
   jt+8NGGXIaTK5QdHlmFxrw0HR2nQSj5IQWIZ235AIaF+IXMoxNIf+//VP
   PVgonUFLfcV6wG9TTqvLauhEZ0h7Cxa9YWVHSUtg2WyvHNUaLe4ufuAgP
   qWjrp26++5E4dYwyAjJl3h0bZI1SwE9L2HmikmB4Zjv154bpFnCqIRNdL
   HElpN3pl3gAp1ZoGYJN/VjisKismVXx9AReCbU42jHoMV2MnlOVwBJWU3
   Q==;
X-CSE-ConnectionGUID: zP0VQNdKQ5+2ksOhop39xw==
X-CSE-MsgGUID: 6dRno5viTUSbgI9f626PEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5204252"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5204252"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:16:50 -0800
X-CSE-ConnectionGUID: c0ZOP36IQ8mdPNE5LQyS0g==
X-CSE-MsgGUID: qeudXZywQ8aSntozS9L1iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13956505"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:16:50 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:16:49 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 15:16:49 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.57) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:16:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NyTOTvhvkq1fh5oiC0bUQDYC098MYQCaB8RVz2DL6yzqOzuVeQBYJ3FfXQf5q7pQVpgeI9sZ466UEUQFp6QxufN3nWMNFVeof2oAMkGpBYyD2UNW28KNp/KCN6iXGqAVo5eK3DVv7P2UDC3mFswpPLdWAQNeyGBiULS0cSPqne/7kRcqV2iE+WVFYMqAmY555qPXf+rn9ZWpnAcrHl+xYFo8mi45/eajwyCa1mhhehhZIYAxPDWtZjCYQbVEEKhVzB8IUuS4dL7I0NmXOT6oHgmG+uB27TGBC89g8M8AzQi8MjcHPQRclrZCkP3fGd10aDM1BfukrLLurylCBTcmQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=chUa1J96jtRuZKRy726NVDHNUbB3gaLCgm8Md8usN14=;
 b=ZFUUI7QrTIId5yqJHskulXE+pnVAgXuuwIJWpWfK5LsriUQsZirVfhjlkG1Pmkj1eZakNOr1QTwQ3R64u9SbT5SKuA/e6yR9oO/zvt/LEogDLEXEKK+3RY5DPdKZWZJ+UbWBuQMElFFh5DT3YzKTUo8qpgcWtMUwpTuT16TV6k1Y3OrYqzX/CvZ2YdMjteZbIT9B9lFhCAUNhzYhwA2hTdtk7EvO4ok+zTEFW+JQwRamaoDATvjpFoW2kdRiGorFipImMMW+sgqgyfjkzd5bBa3A0qO7MQU8QyzyT6oe2nzPQmygeAsdilL73119iLqVk3s8OqtnA+G3RhxJplLF2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by CO1PR11MB5169.namprd11.prod.outlook.com (2603:10b6:303:95::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 23:16:40 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 23:16:40 +0000
From: "Keller, Jacob E" <jacob.e.keller@intel.com>
To: Frederick Lawler <fred@cloudflare.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Lobakin,
 Aleksander" <aleksander.lobakin@intel.com>, Alexei Starovoitov
	<ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, "Jesper Dangaard
 Brouer" <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>, Michal Kubiak <michal.kubiak@intel.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, "kernel-team@cloudflare.com"
	<kernel-team@cloudflare.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
Thread-Topic: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
Thread-Index: AQHdgrFMwH4t9J5HOkaeN3YS36RVSrdKYNlg
Date: Wed, 2 Dec 2026 23:16:40 +0000
Message-ID: <SJ2PR11MB84513E08607F988DCCFD83C2D64C2@SJ2PR11MB8451.namprd11.prod.outlook.com>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8451:EE_|CO1PR11MB5169:EE_
x-ms-office365-filtering-correlation-id: 8a888aa4-cad0-4ed0-d25d-08df50ca5263
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|921020|38070700021|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info: U8yZzqXIPSXu2ujZfSlTaGGpOaCFi+gHRfpl+pvZ23TRY7zvh5TTttBMxwznhpLmA4bmriya0fK1BA3B6CDMTytbARdG244T2oJGRv6i6QiBA1u0jEvSmZDUNhzzD2WYiPc/4aaRjz46lyAAE+NPQeW4UAF+5HuobDzaBkTt8UD8wUjXZik6cgXsGFZnLrx/VdV1stwCRdIlcudcjwXmw+2Sf5Odzuf/H/P5UnTy3pisNKQ+qzERMafJIwwUVR+zSqLsqtHwxlwJGczeTVxl08cCCyfliAEgelC3XJDfU40BwqTEf3y05Z6e6qy0ykB0JLOYG8/56AmJNC2B+fxZoxJjUTPDcSuRDA3IE4yRfT56rZedJ/wosPrDBiPZwClJ9ioB70vg7u00Pmq1nUUCzOKxDu0C6TAkwyh7KVhOKK2M1wvV2vuOxULP9+QkrIpCx5YI1tqYtkAaGl5l+12GKPnWssKnnjyO2zTfw3Sz3I6o7kI8bubyWMrh2nKKtsGe5HYHqzHlRUQjzkkOOTktzkWoqMyVrUckZ1dezEeTk4WrqpfpwTosdlXb98zG1aDEvoaHnxYjCt63L25DFMnf9r5jRdGqVMCFMJLR8EoXkIrq5f5+k7e/UTx68mmhYq0f+/5zyofbSJyQTxxdUJA4kwI2yGiAv11JIry15tkrfIFzykwuYG142nw5fIxOeCgf03YEKk8uOiluAM348f3aZKQ3A04/u5Uhg+OeqJYiPdp5qT3P8jaaW9i8Es6uhllU
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(921020)(38070700021)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NExtVlFyT0FGT3Nqc282VGt6ZXBybVZLQVMxc0pDbkZ2OER2dmNKWTVPL1Rh?=
 =?utf-8?B?aENDWk9ZOUJkdkpPQkEzSDl3eE1TaThpT3V5V0sxdytJOThSMXJWbEx5ckQx?=
 =?utf-8?B?bVZ6dko5ZEc5ME1mMk1uKzFjSWZCZlZybTNvdFZaRUlUQmtENXBBRWVRZGZm?=
 =?utf-8?B?aG9PQThGRE1TVGxiS0hMUTJPZ2ljRnlNRTBpanNBWGxIOGlPUTh1bjdRYVpy?=
 =?utf-8?B?S3lXajRzVnR5aHRiWHRMUGZlK3krRGZSeWtqdmQzWm5WUkcvYXBVRzZjV1pC?=
 =?utf-8?B?MytuWlF5alYyOXo1a1NOZGM4eTJ0RjM2RE9oTnZ6YkVWNjFJTXJHQTlUUzhx?=
 =?utf-8?B?YUFscERIL3lIQnZPMUV1YXRCVGdPS3FsWGdUY2V4d2hEM092ZURQaHlZcytJ?=
 =?utf-8?B?STFtOTNEZHRIdVgwNzIyaFVLdGw0ZWdCbzQrZnB2Szk1TDc0VjB5RnprRGVG?=
 =?utf-8?B?M0ZtU0JmT1RXd3VrTG9ycWxtK1N6VlBUOGJrc2FEdHptT3hiejI4N2k3dVh3?=
 =?utf-8?B?SThCaVMwSHRnU3hJSkZzbGw5YWhBeVBNa0Q1YXRFWldNQUh6R3hORWhQaC85?=
 =?utf-8?B?dFFzb1I0STJVNTNuQW1FMVAyeFJCUkE5dGZMaTNUaDcyek1KUDY3dzFjZEpC?=
 =?utf-8?B?b0RoRVJDbUxvUGV2L3pYdEtFeWt6UVh2aWh3bDhzUjR4c3ZmLzRoSkJWV2or?=
 =?utf-8?B?R2VNUEJoU1puejBseGNPRGM2UUQ5NEg2Mi9OSzhxRXhJUkRsTWZVWkRVUzYz?=
 =?utf-8?B?cURxcXVLdE5oeUQza0tVZEN1SCtvZ1lJU2FZdGJhdllaamt5ai9pWWM1WEsw?=
 =?utf-8?B?ZWppTng5aGw2QzVhbzhhL0N2SHRTSlFMVk5qMWxQZWJ4bEpMbUNJSUIxYk5r?=
 =?utf-8?B?ZW1XYVVMcjVmaldWTzc5L3U0NnBkaDBqWGs3dkEvYnlTeUJUei90NnYrRmk2?=
 =?utf-8?B?KzlyQ3hkZG5TWDBlUU5BVWFpblk4OFVwSVA2UloyOTBSSDVIQmJCWlZkaW10?=
 =?utf-8?B?ZUtCMURYdktYTUtRTjMyT29DTG1EYnltNWNISGhIVm4reGZ6YU5PeS9pd0U1?=
 =?utf-8?B?VG1mOUU5cDZNN0VuekFIcDZtWUFQS2c5TEpoUUxqZWNHc1BvYkdlb1FublhB?=
 =?utf-8?B?cU1ob3JTMFJNdWhVVTdMWGprdDBVanpJSnhia3U3YVpIQ3AvZC9xTWFKRW5l?=
 =?utf-8?B?eUdTKzdPVHdsVmswb0NER3kzS3hSbEJBN3dNRkVzODZ0T3cxMkFLcXNJcitz?=
 =?utf-8?B?WlRNeTAwUlZGaVlxR0NpNi9YVjdjNGZaVlV6RjVpcFhsKzNydmw3MTlQaWE1?=
 =?utf-8?B?cHNBazdaNU10WHFTTlJWVm9QQmp0OUNjZFVjMVVqalhrWTBGQmxRV2JTSFRR?=
 =?utf-8?B?dUJ6aWhtSThrdUFrY3VSeENvRTdXVXVadkFOQUNvMkc5YnRMd0NBRlErdjdS?=
 =?utf-8?B?bk0waDdpUUNDcjViZmphOUxZY2t4cGd0dGpkOFE3V01laUFjMlhyRFdETmtD?=
 =?utf-8?B?TjZYcFNOT0F3cnI4Y2lWa1J2T3Z2NHNKLzVVN0MzMDVuMFVDektLc1hvUlh5?=
 =?utf-8?B?YlRBMy94djVCbVNuSWNCSGwzaHVBZktrbkNzNk9ISE15dUxPL1FEL1JVbS9q?=
 =?utf-8?B?UE1FR0NzdHRwOFljL2VYdW1qK1FQb3JDMnFKUVA0RTJIL29sUkNXcUhhRzFu?=
 =?utf-8?B?OW1DUWJEOHU0RmhFL3ZPUVVyV2w1S3h4RkQ2ZVdRQjd4bU9aWm5BbnhmbGR0?=
 =?utf-8?B?SlhtY2dobnAxMFJWNGZPbUxyK1VBcjRyNTQxUUFlNVl6UEFEZDh2RUVpRmd5?=
 =?utf-8?B?M0o3blY1RVR4Y1hwZC94YU8rYnNWOGNkYzVHYk9wTmM3cjhReHlYY3Uwem1E?=
 =?utf-8?B?MWRqWm1HZWhZNTk5TW5hR3dSRW5lbWwvZFU1ZG9qbHdrS3NRM0ZVU1hOSTdI?=
 =?utf-8?B?QUw1NUJoWmNUakhQTDM1S3Z4QzVFWjYyWVZXQ3RCZFNNR0EyVWk2VXdlem1U?=
 =?utf-8?B?MEt1dFk5aWpQdkk5R3l2Q0RpelpkcHd1b0huZlJQZ1Y0K2pTVUk2a0s0enVT?=
 =?utf-8?B?SWg5ZCtWUEQ1ZmJVcisrYU0wOW5weUNOaUlyeVBpd1VzVVVueVJITXR1MU1l?=
 =?utf-8?B?R1ZtYnVmcEQ3MzMyb0xWamFmOUR5SmRzdVlwZ3NnV1d6UFlKV1lDOFhzZE03?=
 =?utf-8?B?VXNYdUJHc2h2SXhEa2tjcHBMTjMrUVNLTjFHWFZrMisxeitVM0ZDRnh0ZWRN?=
 =?utf-8?B?VTE2SUVjLzNCUGkyN25TWlRXRkN1N2plQUpkMDJORm9GR1VNbnplMUx5RkxJ?=
 =?utf-8?B?Yk1TckpPZjBCYWdDSVRyM3RiZk9lR3VyM3paTjhmU2NXbUlJSFFMUT09?=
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
X-Exchange-RoutingPolicyChecked: EZiAI7R7dnByOhjEG0FfNRPdfOq7Ii3JzSM16TbT0INWFArg65c4lhMK8nA0FLIlvl3Yr1hxHVRRFG8ArmFXUSWXoVfDiBY1Ry8YhM/4DKrX7RJV0xOcqxRIF8L0yc7bDHOnDwmoSpxxORicd0Z8kFMCpfTIBlDNg0J4dw7epd0P1Es1VuN6CbGgA20Vl3oIwo+BjVOXNUpoGpOeeaE3NaPWKGwUsNSNnbDc4fbg/xntvVH80VcVwVu7O+JDp5PgdPZo81RfQw8xh++Y1AT+erSUneOJYm0VKbnIR0HhJ25fKyKDUimj0aMqw3fX78jQB08N/6B31XcRZKg/gxxLug==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a888aa4-cad0-4ed0-d25d-08df50ca5263
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 23:16:40.5242
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iNoEkfYOlg/4QGkyk6UkrleeET27LovvHYexFjnzdEJPDLdgJbWGgHMgW5VKCBtdD19g+AUvzdmqNQSh8mYbSlwcWvvPshb/N8C2Ak2CMG0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5169
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogRnJlZGVyaWNrIExhd2xl
ciA8ZnJlZEBjbG91ZGZsYXJlLmNvbT4NCj4gU2VudDogV2VkbmVzZGF5LCBEZWNlbWJlciAyLCAy
MDI2IDM6MDIgUE0NCj4gVG86IE5ndXllbiwgQW50aG9ueSBMIDxhbnRob255Lmwubmd1eWVuQGlu
dGVsLmNvbT47IEtpdHN6ZWwsIFByemVteXNsYXcNCj4gPHByemVteXNsYXcua2l0c3plbEBpbnRl
bC5jb20+OyBBbmRyZXcgTHVubiA8YW5kcmV3K25ldGRldkBsdW5uLmNoPjsNCj4gRGF2aWQgUy4g
TWlsbGVyIDxkYXZlbUBkYXZlbWxvZnQubmV0PjsgRXJpYyBEdW1hemV0DQo+IDxlZHVtYXpldEBr
ZXJuZWwub3JnPjsgSmFrdWIgS2ljaW5za2kgPGt1YmFAa2VybmVsLm9yZz47IFBhb2xvIEFiZW5p
DQo+IDxwYWJlbmlAcmVkaGF0LmNvbT47IExvYmFraW4sIEFsZWtzYW5kZXIgPGFsZWtzYW5kZXIu
bG9iYWtpbkBpbnRlbC5jb20+Ow0KPiBBbGV4ZWkgU3Rhcm92b2l0b3YgPGFzdEBrZXJuZWwub3Jn
PjsgRGFuaWVsIEJvcmttYW5uDQo+IDxkYW5pZWxAaW9nZWFyYm94Lm5ldD47IEplc3BlciBEYW5n
YWFyZCBCcm91ZXIgPGhhd2tAa2VybmVsLm9yZz47IEpvaG4NCj4gRmFzdGFiZW5kIDxqb2huLmZh
c3RhYmVuZEBnbWFpbC5jb20+OyBTdGFuaXNsYXYgRm9taWNoZXYNCj4gPHNkZkBmb21pY2hldi5t
ZT47IE1pY2hhbCBLdWJpYWsgPG1pY2hhbC5rdWJpYWtAaW50ZWwuY29tPjsgS2VsbGVyLCBKYWNv
Yg0KPiBFIDxqYWNvYi5lLmtlbGxlckBpbnRlbC5jb20+DQo+IENjOiBpbnRlbC13aXJlZC1sYW5A
bGlzdHMub3N1b3NsLm9yZzsgbmV0ZGV2QHZnZXIua2VybmVsLm9yZzsNCj4gYnBmQHZnZXIua2Vy
bmVsLm9yZzsga2VybmVsLXRlYW1AY2xvdWRmbGFyZS5jb207IHN0YWJsZUB2Z2VyLmtlcm5lbC5v
cmc7DQo+IEZyZWRlcmljayBMYXdsZXIgPGZyZWRAY2xvdWRmbGFyZS5jb20+DQo+IFN1YmplY3Q6
IFtQQVRDSCBuZXRdIGljZTogRml4IHBhZ2UgZmF1bHQgb24gWERQX1BBU1Mgc2tiIGFsbG9jYXRp
b24gZmFpbHVyZQ0KPiANCj4gSW4gdGhlIFhEUF9QQVNTIHJlY2VpdmUgcGF0aCwgeGRwX2J1aWxk
X3NrYl9mcm9tX2J1ZmYoKSBjYW4gcmV0dXJuDQo+IE5VTEwgd2hlbiBpdCBjYW5ub3QgYWxsb2Nh
dGUgYW4gc2tiIGhlYWQuIElDRSBjdXJyZW50bHkgY2xlYXJzDQo+IHhkcC0+ZGF0YSBiZWZvcmUg
Y2hlY2tpbmcgZm9yIHRoYXQgZmFpbHVyZSwgdGhlbiBwYXNzZXMgdGhlIGJ1ZmZlciB0bw0KPiBs
aWJldGhfeGRwX3JldHVybl9idWZmX3Nsb3coKS4gVGhlIHJldHVybiBoZWxwZXIgbmVlZHMgeGRw
LT5kYXRhIHRvDQo+IGZpbmQgYW5kIHJlY3ljbGUgdGhlIHBhZ2UtcG9vbCBidWZmZXIsIHNvIHRo
ZSBOVUxMIHBvaW50ZXIgY2FuIGNhdXNlDQo+IGEgcGFnZSBmYXVsdCBpbnN0ZWFkLg0KPiANCj4g
TGVhdmUgeGRwLT5kYXRhIGludGFjdCBvbiB0aGUgZmFpbHVyZSBwYXRoIHNvIHRoZSBoZWxwZXIg
Y2FuIHJlY3ljbGUNCj4gdGhlIGJ1ZmZlcjsgaXQgY2xlYXJzIHRoZSBwb2ludGVyIGFmdGVyd2Fy
ZC4gT24gc3VjY2VzcywgY2xlYXIgdGhlDQo+IHBvaW50ZXIgb25seSBhZnRlciB0aGUgc2tiIGhh
cyB0YWtlbiBvd25lcnNoaXAgb2YgdGhlIGJ1ZmZlci4NCj4gDQo+IE9ic2VydmVkIG9uIGEgcmVh
bCBtYWNoaW5lLiBQYXRjaCBub3QgeWV0IHRlc3RlZCBvbiBhIHJlYWwgbWFjaGluZS4NCj4gDQoN
ClNlZW1zIHN0cmFpZ2h0IGZvcndhcmQgZW5vdWdoIG9mIGEgZml4Lg0KDQpSZXZpZXdlZC1ieTog
SmFjb2IgS2VsbGVyIDxKYWNvYi5lLmtlbGxlckBpbnRlbC5jb20+DQoNCj4gQlVHOiB1bmFibGUg
dG8gaGFuZGxlIHBhZ2UgZmF1bHQgZm9yIGFkZHJlc3M6IGZmYzBlMDg1ZmEwMDAwMTANCj4gUEdE
IDANCj4gT29wczogT29wczogMDAwMCBbIzFdIFNNUCBOT1BUSQ0KPiBSSVA6IDAwMTA6bGliZXRo
X3hkcF9yZXR1cm5fYnVmZl9zbG93KzB4MzMvMHg1MCBbbGliZXRoX3hkcF0NCj4gQ29kZTogNTMg
NDggODkgZmIgZjYgNDcgMzQgMDEgNzQgMTYgOGIgNDcgMzAgNDggOGIgNTcgMTggMzEgZjYgNDgg
OGQgYmMgMDINCj4gYzAgZmUgZmYgZmYgZTggZDcgZmQgZmYgZmYgNDggOGIgM2IgZTggYmYgZWQg
ZmYgZmYgMzEgZDIgPDQ4PiA4YiA3OCAxMCA0OCA4OSBjNiBlOA0KPiA2MSBmZCBmZiBmZiAzMSBj
MCA0OCA4OSAwMyA1YiBlOSBhMSAzZSA1Yg0KPiBSU1A6IDAwMTg6ZmY4MGVmNTE0Y2NiN2JhMCBF
RkxBR1M6IDAwMDEwMjQ2DQo+IFJBWDogZmZjMGUwODVmYTAwMDAwMCBSQlg6IGZmODBlZjUxNGNj
YjdjMjAgUkNYOiAwMDAwMDAwMDAwMDAwMDAwDQo+IFJEWDogMDAwMDAwMDAwMDAwMDAwMCBSU0k6
IDAwMDAwMDAwMDAwMDAwMDAgUkRJOg0KPiAwMDAwMDAwMDgwMDAwMDAwDQo+IFJCUDogZmY4MGVm
NTE0Y2NiN2NhMCBSMDg6IDAwMDAwMDAwMDAwMDAyNDYgUjA5OiAwMDAwMDAwMDAwMDAwMDAwDQo+
IFIxMDogZmZiZTFjNWZiNjQ5N2UwMSBSMTE6IDAwMDAwMDAwMDAwMDAwMDMgUjEyOiBmZjRlZjYy
NDBkMzRhNmEwDQo+IFIxMzogMDAwMDAwMDAwMDAwMDAwMCBSMTQ6IGZmNGVmNjJiZDlhYmU0MDAg
UjE1OiAwMDAwMDAwMDAwMDAwNTM2DQo+IEZTOiAgMDAwMDAwMDAwMDAwMDAwMCgwMDAwKSBHUzpm
ZjRlZjYyOWYyMDNmMDAwKDAwMDApDQo+IGtubEdTOjAwMDAwMDAwMDAwMDAwMDANCj4gQ1M6ICAw
MDEwIERTOiAwMDAwIEVTOiAwMDAwIENSMDogMDAwMDAwMDA4MDA1MDAzMw0KPiBDUjI6IGZmYzBl
MDg1ZmEwMDAwMTAgQ1IzOiAwMDAwMDAzNDA4MmRkMDA0IENSNDogMDAwMDAwMDAwMDc3MWVmMA0K
PiBQS1JVOiA1NTU1NTU1NA0KPiBDYWxsIFRyYWNlOg0KPiAgPFRBU0s+DQo+ICBpY2VfbmFwaV9w
b2xsKzB4ZDZmLzB4ZjEwIFtpY2VdDQo+ICBfX25hcGlfcG9sbCsweGJmLzB4MjAwDQo+ICBicGZf
dHJhbXBvbGluZV82NDQyNDk5MzMyKzB4NzkvMHgxMjMNCj4gIF9fbmFwaV9wb2xsKzB4NS8weDIw
MA0KPiAgbmV0X3J4X2FjdGlvbisweDMyNS8weDdjMA0KPiAgaGFuZGxlX3NvZnRpcnFzKzB4ZDMv
MHgyNzANCj4gIHJ1bl9rc29mdGlycWQrMHgyNS8weDMwDQo+ICBzbXBib290X3RocmVhZF9mbisw
eGYzLzB4MjIwDQo+ICBrdGhyZWFkKzB4ZmQvMHgyNDANCj4gIHJldF9mcm9tX2ZvcmsrMHgxMmUv
MHgxOTANCj4gIHJldF9mcm9tX2ZvcmtfYXNtKzB4MWEvMHgzMA0KPiAgPC9UQVNLPg0KPiANCj4g
Rml4ZXM6IDkzZjUzZGI5ZjlkYyAoImljZTogc3dpdGNoIHRvIFBhZ2UgUG9vbCIpDQo+IENjOiBz
dGFibGVAdmdlci5rZXJuZWwub3JnICMgNi4xOCsNCj4gU2lnbmVkLW9mZi1ieTogRnJlZGVyaWNr
IExhd2xlciA8ZnJlZEBjbG91ZGZsYXJlLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL25ldC9ldGhl
cm5ldC9pbnRlbC9pY2UvaWNlX3R4cnguYyB8IDMgKystDQo+ICAxIGZpbGUgY2hhbmdlZCwgMiBp
bnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9u
ZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV90eHJ4LmMNCj4gYi9kcml2ZXJzL25ldC9ldGhlcm5l
dC9pbnRlbC9pY2UvaWNlX3R4cnguYw0KPiBpbmRleCAzNWE0ODBhMWUxNzIuLmE0YjdkNzcyZTIx
ZSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV90eHJ4
LmMNCj4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV90eHJ4LmMNCj4g
QEAgLTEwNDEsNyArMTA0MSw2IEBAIHN0YXRpYyBpbnQgaWNlX2NsZWFuX3J4X2lycShzdHJ1Y3Qg
aWNlX3J4X3JpbmcNCj4gKnJ4X3JpbmcsIGludCBidWRnZXQpDQo+IA0KPiAgY29uc3RydWN0X3Nr
YjoNCj4gIAkJc2tiID0geGRwX2J1aWxkX3NrYl9mcm9tX2J1ZmYoJnhkcC0+YmFzZSk7DQo+IC0J
CXhkcC0+ZGF0YSA9IE5VTEw7DQo+IA0KPiAgCQkvKiBleGl0IGlmIHdlIGZhaWxlZCB0byByZXRy
aWV2ZSBhIGJ1ZmZlciAqLw0KPiAgCQlpZiAoIXNrYikgew0KPiBAQCAtMTA1MCw2ICsxMDQ5LDgg
QEAgc3RhdGljIGludCBpY2VfY2xlYW5fcnhfaXJxKHN0cnVjdCBpY2VfcnhfcmluZw0KPiAqcnhf
cmluZywgaW50IGJ1ZGdldCkNCj4gIAkJCWNvbnRpbnVlOw0KPiAgCQl9DQo+IA0KPiArCQl4ZHAt
PmRhdGEgPSBOVUxMOw0KPiArDQo+ICAJCXZsYW5fdGNpID0gaWNlX2dldF92bGFuX3RjaShyeF9k
ZXNjKTsNCj4gDQo+ICAJCS8qIHByb2JhYmx5IGEgbGl0dGxlIHNrZXdlZCBkdWUgdG8gcmVtb3Zp
bmcgQ1JDICovDQo+IA0KPiAtLS0NCj4gYmFzZS1jb21taXQ6IGMxYzM5MTM3ZGNjMzEzNDAxMDU2
NmZmMjlhODFjOTMxMjRlZmE1MzkNCj4gY2hhbmdlLWlkOiAyMDI2MTIwMi1pY2UteGRwLWZpeC11
cHN0cmVhbS1jMWMyNWIwNTQ3YmQNCj4gDQo+IEJlc3QgcmVnYXJkcywNCj4gLS0NCj4gRnJlZGVy
aWNrIExhd2xlciA8ZnJlZEBjbG91ZGZsYXJlLmNvbT4NCj4gDQoNCg==
