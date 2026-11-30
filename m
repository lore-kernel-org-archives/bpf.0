Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033771;
	b=Ti/Nchd34DUenx72wqHc12vHAxBDkfjmyyGb4F66zUlSiSj3RyTUEOPIT63mNG7VpL/r
	 Rka/Rk0TJW7Lf6v6esulmlUG572PQLU1U/x6qRtmhXbpFH3EYwwmwD8sGSXwSsw3WHBPg
	 +868rEPB96rPnxWYIDIn0i1r/u9MUWeB1wb9QeuBF7U2bg5rJbq95rlf+r6HiXoWQQoCM
	 ZIT1fAVlvbAblg+EqZgSBoEdxS7gNffsMb+aWMpiR/GmQxhCZ060OdNkQomxPVxBbzeB+
	 NoLmTFzVg++5gsr540gRIJ0Maw1AzIbdGoPpvnxaTgN2nqUHsrmuC7S6F6b/YrfVjmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033771;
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
	bh=g2E7+41XW6m4i0m/ROLF0lh4jRXpJSFQTW1sCmQLV9I=;
	b=mQBz1Wsa9Swbt+MCYlMFypHsi9UYvBiGpx5g0M9yiKzKnUytRwPTMRdFB4c1TuqWCgxS
	 yDhsRXFoOy8SqJ0105aG3hbmyVG+WJzAAGVvRj3al+mr3RtBg3l1yKTU0PcZXuwFbzrR8
	 tYWO/JdIDovEkfqwoH9Wp2lRZlekwh60xUgt4mEkaQ0dez64KxY2UirWC+kylg4rbA9cB
	 O22SsY2O15olo4Ie7WCTIEz0GMya0zP8/cE/uLp5kd4kfTljrzCZOn+zNvfoV85yIO8dJ
	 5Qc9TjgiLGo+xjJS2UFQj+deIoLE+U9y9PVKvkhmDO7S4kdxGhfm7KyuSEgyMkEPdhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DlKCHoos;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA84606A339;
	Mon, 30 Nov 2026 10:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA84606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DlKCHoos
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796033771; x=1827569771;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=g2E7+41XW6m4i0m/ROLF0lh4jRXpJSFQTW1sCmQLV9I=;
  b=DlKCHoos7ITjNOl5HHwVUvWoNcWOCgBOQHLTykv+PBy+EBInd98yWgY0
   7Vo3i3sZYdM3oYtfJNUDV6pFKmZmez52uqMwG27EvzVFwigt3WBdZzzNB
   NTfSxMAu1UDNA/OJaJUTL5tG5KARQfAHX1DPINYAJr4+eb+EAdv+kMgfX
   crI+i68Itpyi0rp3bCf5iEqdhbwKoFgjuE1FwlrWPfqswweP7jXQdDSX6
   PjNPnq8H5ZkG0UfRqbJiqqd5Q8RmfEb54ESVRNUexuFIIAn1rC1biqSFC
   1EjAW8+IGVfeVrmr0zdDDoYuaaZADK40tvGgwfDy0iSqO4bV09A9HyKDJ
   g==;
X-CSE-ConnectionGUID: 9oaIDhXYSy2YNbOHUKrk7Q==
X-CSE-MsgGUID: mPizLyfrQMicNmFW0jorBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4746195"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4746195"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:16:10 -0800
X-CSE-ConnectionGUID: V4SMKI8LQQ22/9QeKPJFOg==
X-CSE-MsgGUID: 3yupRv3MQpiaatL6TR5z5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13125084"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:16:10 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:16:09 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 02:16:09 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.13)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:16:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uQqIaIw23AZhsOHr1IYmXTaZvse2C+pDe9Aui3oxySdRFyE8OD3NoHXEu4DsXFd/7tMVJbKI613MtiOECzHJVU2EEsDYhdTF88A0ZcljvVzDijABYUgqEdOlpPbWK7iddNJLLy+AyRkstZST2jLoHW8x2nzF3MUbPIVaSY8KW+T6u+W/jIgoWqB1TUudEF455tkdqUZ5FrOkMdfeLGR10lekQKLAX8yGa1T6x2StR4oIaWS/O6KLYZWVBpBVgZfl7wrYFLOM07fTVUr9hMTB+8noOoxoX9sdmbkVVdHN2A9vIqPcndIiPBkr1uXQxXIWdVGqv/j+zDHjvkkA5QgUGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g2E7+41XW6m4i0m/ROLF0lh4jRXpJSFQTW1sCmQLV9I=;
 b=jG4K1tXQZV4KvXWbAlJMtGvJu1JpraQYnlMdUHHz/Uu0ASESp997rKn216dzpjzDo/PP2JT49/oAfGSbKlobJF5BMv6SYWHad+RzbM74/JZ34TkA8C9OCyBHd1Dka38gIaz4sUl086I3T+ojhFHPHU1/b7kxFFZIP1FFZz0A9aBqvl3FxYcnPTfYE3xDAlJFKfi78EVYuw3+dCHhtodoQUd0igDLUaSC2gZ+H6k8bxTExEh8Q0ajSC9COK39Ov33vYh1cFcN1BamndITDAGrm87ddC2fa40AK1MfVYzhfS1dYom3TEBvcmZqa/qAEhy6bfqcNeh+uFIwKvphJ5mFWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22) by PH8PR11MB9722.namprd11.prod.outlook.com
 (2603:10b6:510:3a5::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:16:06 +0000
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805]) by IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:16:06 +0000
Date: Mon, 30 Nov 2026 11:15:55 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Hu Xinyao <huxinyao@kylinsec.com.cn>
CC: Magnus Karlsson <magnus.karlsson@intel.com>, Stanislav Fomichev
	<sdf@fomichev.me>, David S.Miller <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, <netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] xsk: Fix locked_vm leak on partial pin in
 xdp_umem_pin_pages()
Message-ID: <aw1M23Zw9skiqXgK@boxer>
References: <7E0188A1F2D2B61B+1796007332.199083-1-huxinyao@kylinsec.com.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7E0188A1F2D2B61B+1796007332.199083-1-huxinyao@kylinsec.com.cn>
X-ClientProxiedBy: DUZPR01CA0142.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::22) To IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22)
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB721313:EE_|PH8PR11MB9722:EE_
X-MS-Office365-Filtering-Correlation-Id: 9777c911-f68e-40ee-95ea-08df4ecaf222
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|22082099003|18002099003|11063799006|10067099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: V8nGTQpcn34KImq6RstrUVffcdkk/GaFlxXtfaS5yRn+SpWtztnXAMeZy/OXyDbzSLKejr6R0LiUrahnnumVwB33cB8WrF2YbdMPP+HocDbDDWCzwO+G924lMbmiDfLRd+kNt7eq549z4jruyf0JCg+8l/qCbbKmT9F0cyVKCVccpHjKcOrUP5NshIWTlw91TzEg11bQn4jKhYGZC6c2kJ6GH5jGLsuo7fdo3SgWYTn6VsKF7daSwlckj9A5uH2CuVr31S5QAHn0BTb8Pg0jBdpIcPUSEbFrgwrhxS8i5mS2IhEK5+ZnfhibRzJsP0+MJnO+9V/k69jHEuOvFy0fZkwp/PQ1BxW7CSQ0RtwBe+Yq/g97sfMq+Y3/OU7yY/cMcMkeTVRSLWzqV3sqFFELCSu9eOuNAfcrivZt6pE7iE5HJtPoyjZVtud2/cWIf2kZjF7qcN9K3UP8garAXZjDwqU80wg7U9Aci4EZkWuszzccBZvXqUHhX4h9oeccbf3eMXbWndy+Y0hi/sAv7MHYSpDwvYj2dM88JP0Q8pK21dRK2dE3pjF/kozznDxea3wZ5L7IiLtzaWDyaudxj6IWrANgQ9mrkFCmQLxdL+bZXBOP64S36+6SCsUS0SUlDTMg
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB721313.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bxhFx5k+ZoVH/MDh5G4tcSfu/s4hKRfKYoSOZdaLGlIvIi3XNoM2DnZ3lRLw?=
 =?us-ascii?Q?wZLSbT1i1xMsXFJSKHdcoEoXAdW5l4jimAPrapHT9VD2rZZD0/Sk2nYB69Ld?=
 =?us-ascii?Q?CoRyOZv0sL9JtGevRhOOkeUrpjt2oivijE1mKfCABFniabhYwSwstZzqD6C5?=
 =?us-ascii?Q?iwbJ5Xk9SBMfG+S6Yfb8B4O9T0atOQ3iFDBZg9rMSPKsuzFOUVHFv8h79J+G?=
 =?us-ascii?Q?PMVPsFT8jfhl4mc7R9F8vaLhGvVldMvPPY1dM3wMIrYQFk13O77xNXqBKlvW?=
 =?us-ascii?Q?mJbAuT9qqLdZpJOTRjLRkl04bASxP29aD8ByHkDD26dNadX8eeNp53A9aS4Z?=
 =?us-ascii?Q?62Jgue4e6xBAjH//g6dQoPOh18D06JwN9HvnwZxFy+toWuZzl6gKwqVCsx0r?=
 =?us-ascii?Q?zSc1xg34+cnfE3bprbKRXMIDGH6a5vGDtFopx801r82dHSJi5DLdG4h645zA?=
 =?us-ascii?Q?lsyIRYZLhvHvC4JfKjF6yARWzZibRJ9zLI0EFDcm+tVDVePnuXq+6pS7N/zf?=
 =?us-ascii?Q?r0cbspSrDfegEofB5lA9qxqit5tF8m4Bbx4k29fquLXWN4Ds4ygJYZxjpIva?=
 =?us-ascii?Q?wWgI1SUYAyf18enyBU+ZwKZDuQdXRFBthqmjif4Kxsay1PkmUKRlNGJj6KtB?=
 =?us-ascii?Q?MhRTme9j2L1CfpS3fUGQiFZiNGeKX1N8bt3pbZQRT7MN9UHoqqofBJLK3s33?=
 =?us-ascii?Q?Tsq6UV1M9ruhL5CRaMfouCBE6489Rshpoga4zuoeRd7fRK2l06r5vUdVY6e+?=
 =?us-ascii?Q?eu5/lGZ7bCONP6GeEPvl+cVcv3TaT0VX0ZyLSSvLMTtonXNGA3+OAGYARwIz?=
 =?us-ascii?Q?mPJ3UCU+G9m0vWs621mqj9/FdzGeHyaJ8GhwQYdqdRzT8nFnqE0a4BlGnNRA?=
 =?us-ascii?Q?Ev/1nWGEy/K+tarWhOEaKqXcp3PHqnPrmHLxieL1vdWbUE0bWj6AfkeEeBJI?=
 =?us-ascii?Q?ARn+6EibghHrC4UouUeyji8eQN7H7Dd2hP2VhWMVYvoNy6LSdgVvOicJGOw4?=
 =?us-ascii?Q?yFHysD8zCMUKsudSIZvsH0DP+ikEDvBxY8a9xRBHMxAruQRbLGcx2mNgTaez?=
 =?us-ascii?Q?zDYECPej3KA99GlSGCMX9nRUO3645ElSSYyVGKKBYNwYqyS7GrASJ+fF6pWQ?=
 =?us-ascii?Q?xJL9d7qlwGXDNcjrIQT52eKAkM7TR/282XZw3yOuSZSXpqflYixetGPnlf5L?=
 =?us-ascii?Q?/ik8g0f2c3+XV054sPDkftrlrQ6e3SD+mLfHQAGhmzhpPqDjLl9OfX8zn8BA?=
 =?us-ascii?Q?FdstF2ZiAOf7uBxeGGGEKzOVcIniWwC4AMXDFr2OpHuDXwhB1IrdHcQ94TuG?=
 =?us-ascii?Q?cWuj8oAk5LoLeAzVadA53gWy6FH+Dc0QnGKQdsJA5AhYAspT5homeGmwHuFB?=
 =?us-ascii?Q?BcgHweWEI0S5m72kdcGJNWsp/Y/c2uqnlj4yZgNBn9Lk1MXtFPI49egMn3nd?=
 =?us-ascii?Q?itk7/mDb7UBn0cToULJm8GML+cvjQRn+AT5naXRZ8oxg1B4s2GDN/deWv4Ry?=
 =?us-ascii?Q?hCq9bSmzvm02HmSwfG8IfgiymYI9wya9H7jirJWStjDtgX8AZL5O5AymeWID?=
 =?us-ascii?Q?6NVQdeE7kmBbB+S8WLlkaGiEZ/Z9G62nWk1843hUTaF9p2bSO9sglbhSLh61?=
 =?us-ascii?Q?6Ru0HwgnGo0wCWOA+EUBqnJJDKb+PqVl0FDTtTcAUcFNcJYbPeNJ7BipFfUM?=
 =?us-ascii?Q?ECdrlsfADnApyzBRYBQ1WtskASW/CXLA1WMps852PqTwbGMWN4s67/jDP5lF?=
 =?us-ascii?Q?nQlKgBH3BubshY1SKKjUM5apzYQbdVs=3D?=
X-Exchange-RoutingPolicyChecked: KDfhUxtdQ1CuJDmlsuvmbT8L6f4OtPQpe0ihwX+1Jlz3kgpduS7B473Ao5TAP2dso8JMIQsojRXMbb3UfX2lyt7ovvn7bBDOXOV3JoNJaMg005kF5e09lS2445cbuGeZTu2ucXIvv2GKrXAdIKlhQ2AFfoQALWB2/uUHKR8a2I2xXGkpGk9w3693XCt2JlOMlFKRI3HjxBEaZyGGk6C5nZozc+5GRebzRMe6Cyr9tWEQm88Pz7MVhdJLMhaiBsYi5SKvNMmO5AtROoQ/HOS/Qee+ToBhQesKclX8guz+08AyXYn2Eq70AX2UXjdUv8xGIvbaoWG8gYQNLUy81AS2Cg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9777c911-f68e-40ee-95ea-08df4ecaf222
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB721313.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:16:06.3411
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RPCU1AtzXNkbMH9Hh2Z+wWxXJt76hTFBsbHGPZ/XLKMosLISAxOP824mQ8nvX1/yAQF/cj/H39umIJu0Tock9QwXsNC8byGkn/ZmMovkXKs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9722
X-OriginatorOrg: intel.com

On Mon, Nov 30, 2026 at 11:55:32AM +0900, Hu Xinyao wrote:
> xdp_umem_reg() accounts umem->npgs pages against user->locked_vm via
> xdp_umem_account_pages() before calling xdp_umem_pin_pages().
> 
> When pin_user_pages() pins fewer pages than requested (0 <= npgs <
> umem->npgs), xdp_umem_pin_pages() overwrites umem->npgs with npgs before
> returning -ENOMEM. xdp_umem_unaccount_pages() on the error path in
> xdp_umem_reg() then subtracts the reduced count, leaving the remaining
> pages permanently charged to user->locked_vm.
> 
> Unpin the pinned pages directly without modifying umem->npgs and drop
> the now unused out_pin label.
> 
> Fixes: c0c77d8fb787 ("xsk: add user memory registration support sockopt")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>

Thanks for the fix, this has been already addressed here:
https://lore.kernel.org/netdev/179562059260.3381969.13546710565371160648@gmail.com/

pw-bot: reject

> ---
>  net/xdp/xdp_umem.c | 11 +++--------
>  1 file changed, 3 insertions(+), 8 deletions(-)
> 
> diff --git a/net/xdp/xdp_umem.c b/net/xdp/xdp_umem.c
> index cd86433..2477746 100644
> --- a/net/xdp/xdp_umem.c
> +++ b/net/xdp/xdp_umem.c
> @@ -108,18 +108,13 @@ static int xdp_umem_pin_pages(struct xdp_umem *umem, unsigned long address)
>  	mmap_read_unlock(current->mm);
>  
>  	if (npgs != umem->npgs) {
> -		if (npgs >= 0) {
> -			umem->npgs = npgs;
> -			err = -ENOMEM;
> -			goto out_pin;
> -		}
> -		err = npgs;
> +		if (npgs > 0)
> +			unpin_user_pages_dirty_lock(umem->pgs, npgs, true);
> +		err = npgs >= 0 ? -ENOMEM : npgs;
>  		goto out_pgs;
>  	}
>  	return 0;
>  
> -out_pin:
> -	xdp_umem_unpin_pages(umem);
>  out_pgs:
>  	kvfree(umem->pgs);
>  	umem->pgs = NULL;
> -- 
> 2.43.0
> 
> 
