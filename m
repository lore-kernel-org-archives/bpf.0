Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797881152;
	b=d8uUloKEJuTezqpR6zn19Xxx+MtdXIns7HqRmM4H3bjMRjm1GTEKXpJfv72e9N6ndZvo
	 cfwpED81LZHgNnQAsHDDV8KShQhOnF9/s24De6rIYhuEkttHvfg3iUgj0VEL1tlew6LyM
	 /LurPEBSudsKLosCv/1Si207tsU4wwk1FGoCDDyHbuEyVOaTV3HANUBojM4NksELaQG3x
	 Tvekm0wjf7PqwnLtfmuxdbwP1ZReRRi0Z+HmSMN/GqCmAD0/chbBlg0E2zuX2Urj2w68/
	 OMUE9Q7j+p3om/EUW72wC/d6xA/KhRc428S8vB1RGcUjfyU7c1USix0CaxhEnIzVHAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881152;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+So6kJ/dNoUBNsYWgWIPTN6b4DMQhATawe0GVGGL/Uw=;
	b=DW5dFQUMQ0Sw/t5cn8YYW/zMZrOK2Ay3IRUbhNCbN7FFyks5pmw7cehEf76BfJGuYtyH
	 BZ0P29DJJdRvoMujMg9N65uGmBabPDYjyReBTsjfAFDJ1im5bviRyJjRdEamv5L1E+E8X
	 6s2PnNr5N80MKfhsHzqYo/gietU9YDdDo1KFg0F1Ye9Anra0Y+A+nQczB8SoqITWxBpBm
	 iW2vfi67BaWF/NcN5iz3dPRWuBShMipCzyJIfq/fZ+k7WYO6F26UTmgoNOYx8vSvdw0fs
	 tI0ZK/nat3uzYY7wPeHgySfrwFsyh9geV4VkmUhL/8ypyoZ5lPCm6Oj5Q15gElwQsUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lk2NCzYp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.67
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013067.outbound.protection.outlook.com [40.107.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584A8606A31A;
	Mon, 21 Dec 2026 19:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 584A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lk2NCzYp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DYXrh1gVm8nDVqsZEWxY2mDrL1w7IeowqNvcFIM39LieAyOCF0H7WiEqqO1uhUO5RBPbWZ/0QYsps9aulkeQOQR4zZoBhXwE3qLBwetlAk0DBlcb4uxpCoE8XxBvv7ALdQrbsQxX4+x7WC48mBR6mKsx8Qmz6QzU9eJ6lnYs+0bqJIcqX+ESZBErT3sXn4k204FQYOjwbaZoGwyfdhflD2/Y1nsOErG2y/hdC1X/mnAg/OnIWKJrxh51RJYT+gvaSUpO3O/1UN+C6W8G1HtVB34flhMEpdo4cm32iGthojkGZiVFOHLzqWUeBdPjInaKuqKylv4oT2Vo7o+pnSN5wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+So6kJ/dNoUBNsYWgWIPTN6b4DMQhATawe0GVGGL/Uw=;
 b=BGmdShMYQ0F09I1ywdkHDVTtEko5oDU/PYSkULg2cMWnc3NHPCYMQojTxKmwamP3/8M4MVH7frbL9M+Yzyv1yDSuJwuB/qKqb8q7SRa4I341IuhE5ysiZdULqF+R4RAxuRpSCGcL2ayRfkbUrYzQE0DPTEggMHgB/0SjgzOaDeGzKAUrcpcdMkYFAu4pkuQL0mkPaJeMqIfLvlkYIDXXFwwP8tBTFl23fVrv265NBYEqLv380CMzy3WHZKzjue9YOItptsqDo9Wz6Bov5ux7+RJZiJH6Cqo5HZa5d8HReiuj4gVl0k2zTzRUansNkS/opN8W/iRb6cgB6KZ2KH0IFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+So6kJ/dNoUBNsYWgWIPTN6b4DMQhATawe0GVGGL/Uw=;
 b=Lk2NCzYprzCyS8Or5cZBYmcdnrJ18eYUWj3Of8glolnJpNXUA4l8rf5bSEoh6ZkWhkg+Gkf899+MqhB7eUtl0MB/EELClKCO2yd06GfdKKWMzmafzE3r0wJAkT2rWIo7DQErTtwPFdyq02duKfCR9RAOHiF3lM3X/sD4ScAlhec=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8817.namprd12.prod.outlook.com (2603:10b6:806:347::8)
 by DS6PR12MB306834.namprd12.prod.outlook.com (2603:10b6:8:4c5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 19:25:48 +0000
Received: from SN7PR12MB8817.namprd12.prod.outlook.com
 ([fe80::2315:726d:7ec3:416e]) by SN7PR12MB8817.namprd12.prod.outlook.com
 ([fe80::2315:726d:7ec3:416e%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 19:25:48 +0000
Message-ID: <33b9a9c0-8e72-49f4-b3a3-a8f5d2f2333d@amd.com>
Date: Mon, 21 Dec 2026 19:25:40 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 1/5] sfc: fix core_txq mapping with
 efx_separate_tx_channels
To: Jesper Dangaard Brouer <hawk@kernel.org>, netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, tianyi.gao@linux.dev,
 jhs@mojatatu.com, jiri@resnulli.us, willemb@google.com, ast@kernel.org,
 daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me,
 bpf@vger.kernel.org, kernel-team@cloudflare.com,
 simon.schippers@tu-dortmund.de, j.koeppeler@tu-berlin.de,
 toshiaki.makita1@gmail.com, mkroemeke@cloudflare.com, matt@readmodwrite.com,
 alex.austin@amd.com, linux-net-drivers@amd.com, ecree.xilinx@gmail.com,
 habetsm.xilinx@gmail.com, ihuguet@redhat.com
References: <20261218131918.595978-1-hawk@kernel.org>
 <20261218131918.595978-2-hawk@kernel.org>
Content-Language: en-US
From: Andy Moreton <andy.moreton@amd.com>
In-Reply-To: <20261218131918.595978-2-hawk@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PR3PR09CA0001.eurprd09.prod.outlook.com
 (2603:10a6:102:b7::6) To SN7PR12MB8817.namprd12.prod.outlook.com
 (2603:10b6:806:347::8)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8817:EE_|DS6PR12MB306834:EE_
X-MS-Office365-Filtering-Correlation-Id: 09c524cc-771a-40be-be04-08df5f98375f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|5023799004|4133799003|18002099003|22082099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261021135927099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ig0pwzeMlLDMWp2etnnzGRsIvbqjeJ8wJXnMrJHbARm/YcclXGH0iIC4JgurlOaAau5SBrkmjfWa67Jt4JSvv/GgSSiRtl3c+jnFUrwwHz7f2AgZ4T6FegeZ91WS/PnS78YR+R9XWYs+91lwzQ8g5FPDZrbr0WAKh22i8T05DYBbfdjZ6Zx8qXH/Z+Bv+xmSNEyjhkuROjJ1wzFaYhygJSIF8IC16WOOXptB29CGlLLO4X+wa/dU0p7ez13PgzcBH19sLgwYF17DhbUHWKHwoZyoSs3GLHDJpexdCVReJoiXGd6MvK8cZO3DOgcrd/HU81wtfIxzapWPM3RJmCVVltuUBK9gNhYoASb+VoUmDdO9JMO/rE+GElnmGXZ3t0EyMBdpijbdz/gizHes+LmSdHxGa6KdOlLJ7ix9qHnlABRPiNKFtISY8LirpRAuI0JlB87fNb3KF3G7d5x+ogyc1bx8sgxiscPLFRhU1NdRUZQiTQ5BRbTfcs0ZVPUhTlt+1Y6az1jIbOd8CUgK3saWcGJbrmNVEibH+D0G6zHJI5rdehWB0nU/vv5qt3aWFC7XdM/5JB1rmEcY68lnG9xrds+BDYoTWiwD6MZ2rurAHMI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8817.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(4133799003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021135927099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UEJoSXBpOEtQUjU2OGJVVHZ3U2N5b1A1ZUIyL3NpQkRnblByV3I0a1paRy9N?=
 =?utf-8?B?OUVtODVrdjluRWJmcnJGeWh6TDAzTkN1QlRpaVp3RDZEcklRME5GYk1WcWZM?=
 =?utf-8?B?c3NFREpSOTJWRUc3cXVsSDlqRk1WTXArdi85YU1mSVVsSEtWcDBoZXhTeXU4?=
 =?utf-8?B?dmR5UTNsNUFObys4SWtwKzVBcnA0RW8vSlBBck5KWVNPczk3TnJRa0V4ZVhW?=
 =?utf-8?B?MWIydkErOE1wbFpWMWdoR2xUVS9YdEFHeUVuaUhhaW8vWnE0d3R6SUJ2MEtH?=
 =?utf-8?B?aHpvSzhBWXNHcyt0bk56SFNEYzVEMFBua0dWQUpZemNSclR4cWtpaEVRcTl6?=
 =?utf-8?B?ZWo4KzZiU2Fyb1k5RnRjY3Q2MmRJS2dsbm1HeHhxWjk0cm8ya0VwaDJZZFpR?=
 =?utf-8?B?a0tKbzdMYWtjTGNNMEkxcmlRZlFvTzg5SURyVkFzRjZncDlzZCtOT1pLbTQ0?=
 =?utf-8?B?b2VZTFg0blpHT0VUUnhzOFlxanh0dFZkZ1hYcm9nV0FTRmV1SEdZbFo3cGJJ?=
 =?utf-8?B?RDNBSEVDc0w1MEFlTE9RbVNzNzFtK1dONGNIWGk5UDJqMmlRcVRiSlhCWjBE?=
 =?utf-8?B?bmk0RzRZZUh3U2t3TnlpOUZDd21BelZ6VEYwTTkrejA0bkVMTVZSR3J6TzBW?=
 =?utf-8?B?OTVnL0Nma1M5UWFjUnlYZVhIOHVEUjlqYU9OU2pUOEV1Y0UzNGpBQlZoQ2xv?=
 =?utf-8?B?Y3JsODFuSkVvTGFKcEh5cHptN0ZhN1FybGp2RmVDenBCR1FRUWRpU0w2RGZJ?=
 =?utf-8?B?TnpKcWZrUXNVWVFtTnhpcGpRbFFZU2VlNDYyR0lNRkllWmJuVHRRZktXS0dm?=
 =?utf-8?B?OE5XZmJTM0RiajZBb2UxNTBmZWxiaENpRUk3Wk9hdU1QWmZrVjhSNVlNMVB0?=
 =?utf-8?B?a3hqejg1eHlsR3hWakVHeUFPWFBsWWZ1S1VRZWFBZkpkcVBITVpLcWFUWlF6?=
 =?utf-8?B?Yk0zbDZOYy9uMGRVQmFteDM2OEJsRzEyQXI3aHJPZlVVd2o4MTJoNWtaWWFB?=
 =?utf-8?B?d3AydTN5bFc1VktidUpnMFFtSU9wR2JGK3FLVjhQUWE2d3VpbTc5RXJyZndz?=
 =?utf-8?B?WEJrWGNxSVFOeWtFcDUxTzY5VmU3czVaendjOWZJMk9Mc3l3dUhwTXFsN0hG?=
 =?utf-8?B?TWZFL0FiRHB6b2s3L2N1WEJqYTE1bHBMSnNvTEVtWVBWRVpjczZLOUpvQlhz?=
 =?utf-8?B?dnkvdXFNYktuY1JGcXJ5VmkxaTE3YlRvMVZzTCtFbEF2T2lGSjlkUWJicVZQ?=
 =?utf-8?B?cldhOHZ3bzh6VnVSeEg2bzRFL3RZbDJaaGtwQjBVcU9KaXR3QkxQVDZIRTZk?=
 =?utf-8?B?YXNiMXM3aW0zTm1XMW0rd1dQVzNLVTZ5a0FLL3p6VWFZaTU1bGJjamNEczMy?=
 =?utf-8?B?bXdNYVY2YWZIOFF3Y2tiTUxUS3NocHRnak1rUFhpNWxBc2JnNXNJM2lQaWJN?=
 =?utf-8?B?N2lGZ2FEampvTG5jVlJiSU5maW9BWXFMYjNRanNXRCtHMWFFS1N6V2ZNTEpO?=
 =?utf-8?B?ZmwvWGYxLzNCdHYvbGVrdUVULy9EYmZmaFRSRWl1MDVHaVRFcStJOE9SNEZr?=
 =?utf-8?B?ZjBiRWpWWmFlbmIwZUw4TGxPTGVrOGJMY1BhYVEvdWVpUFRsYjg2VEV3Zy9a?=
 =?utf-8?B?UGhPUlNraWFMOTBRWkIycHJudGFPcmxIYXAyTGhmTlpxUHB1R3hEazJodFpi?=
 =?utf-8?B?YjAzR29VYTR3ZFZtYjI3cklUVlNJT2U0anJaOFBUU2x5U0pPcStCMkpNbHA0?=
 =?utf-8?B?QTBNSERYRlU4ME8yZ3FOcXdUTzdnTjFoSlk0NVlyRlVBdGVsTFhLZjlYQllp?=
 =?utf-8?B?QURmVHJ6UVRQeHFkR293NHhHTTU1d1JmK0R3ek9yYXFleDVuUDExcDhnMVNM?=
 =?utf-8?B?bnoveW4xYTJERzlXWlhGMzhvdHAzaDhHWVovWm5ROUl2K1hEV1FBZWRqQ25R?=
 =?utf-8?B?TitVc0lFdElIcUQ1UHFpK0FCOVFkRTlsd1hXcUlyU015b3pnYnRjRnBWcjBT?=
 =?utf-8?B?Z3psNitydUZhYXNoT2hQMzQxcmtJendMSm84OS9teDNobCt3RTRoY090VUhY?=
 =?utf-8?B?QWtVTUVKZEtJOExDSnBkcWEyQXRGTkJkekFKNGVFUkRGK1p2TFBqeDB1bEFr?=
 =?utf-8?B?U1lXMHg1N05OMzVaQWp4SzNFK0pNSmJXWUdmNnZxR3JIZjV1NjdoV1h6eEs2?=
 =?utf-8?B?aEM2QUxpN2F1V0ZEcTUvUHZqSEk2azRlN2lSQ3VJWHh2YlV3emM1TmQrWnJ3?=
 =?utf-8?B?QktyV0g1VlJzUWxIVVJzdmtPanh0aW1MaVpQQlkvdnRsS1FzZTYrTTlWa3RC?=
 =?utf-8?B?Q0hkakNINHRzM1JSR3dSWS9aby9PbWNJZkRRdjBBd0p4R3BZRldDZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09c524cc-771a-40be-be04-08df5f98375f
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8817.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 19:25:48.1383
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2DC+axEB7BRdbnk50jiyw4byDfVjj0PJJfix4mCHYjyXWsWFYkHO+0Y4KLk325FMx4hticGEzLvHFplYJdY8mQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB306834

On 12/18/26 13:19, Jesper Dangaard Brouer wrote:
> This is an offset bug, and it only shows with the non-default module
> parameter efx_separate_tx_channels=1. Then the TX channels start at
> efx->tx_channel_offset. efx_hard_start_xmit() maps netstack queue i to
> channel tx_channel_offset + i, through efx_get_tx_channel().
> efx_init_tx_queue_core_txq() must invert that mapping, but it does not
> subtract the offset. So core_txq points at netdev queue
> tx_channel_offset + i, not at queue i.
> 
> The driver then applies its backpressure (queue stop and BQL) to the
> wrong queue. That queue is at or above real_num_tx_queues, and the
> netstack never sends on it. The queue the netstack sends on is never
> stopped, so packets build up in the NIC ring, not in the qdisc. A
> qdisc like fq_codel then has nothing to manage. When XDP borrows the
> netstack TX queues, HARD_TX_LOCK() in efx_xdp_tx_buffers() also takes
> the lock of the wrong netdev queue.
> 
> The offset was lost when commit a81dcd85a7c1 ("sfc: assign TXQs without
> gaps") changed core_txq from tx_queue->queue / EFX_TXQ_TYPES to the
> channel number. Before that, efx_set_channels() had subtracted
> tx_channel_offset from tx_queue->queue.
> 
> Subtract tx_channel_offset, as ef100_tx_init() already does. Only
> channels at or above tx_channel_offset have TX queues, so the result
> does not underflow. With the default efx_separate_tx_channels=0, the
> offset is 0 and nothing changes.
> 
> A local Sashiko review found this while reviewing a dev_watchdog()
> change. Code reading confirmed it. Compile-tested only.
> 
> Fixes: a81dcd85a7c1 ("sfc: assign TXQs without gaps")
> Reported-by: Sashiko <sashiko-bot@kernel.org> # Running on a local machine
> Link: https://lore.kernel.org/all/CAM0EoMmdp2QQHJFMvY5oUND5g8cc3TCfa9Rw5-fHTa3QMR6cUg@mail.gmail.com/
> Suggested-by: Jamal Hadi Salim <jhs@mojatatu.com>
> Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
> ---
>  drivers/net/ethernet/sfc/tx.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/sfc/tx.c b/drivers/net/ethernet/sfc/tx.c
> index ea0fc1000476..5e308616dc15 100644
> --- a/drivers/net/ethernet/sfc/tx.c
> +++ b/drivers/net/ethernet/sfc/tx.c
> @@ -596,5 +596,6 @@ void efx_init_tx_queue_core_txq(struct efx_tx_queue *tx_queue)
>  	/* Must be inverse of queue lookup in efx_hard_start_xmit() */
>  	tx_queue->core_txq =
>  		netdev_get_tx_queue(efx->net_dev,
> -				    tx_queue->channel->channel);
> +				    tx_queue->channel->channel -
> +				    efx->tx_channel_offset);
>  }

Acked-by: Andy Moreton <andy.moreton@amd.com>


