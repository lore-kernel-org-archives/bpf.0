Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798137681;
	b=cB6/PrNNAESItHYR4K2QKDRbor357E5qPex6HFDo7dxFpbPKMLlzuiQyy9bXNTmjBaKs
	 Sxksez/saIl2ShFmvJ/DEKlb7bZaaKUp5Kbat7NLiaVV2ETEOumFV+jNheaQprPU2A4gP
	 KYNkT66/13nJkBUoKHXMX7toJNfrmSclArxvmXvmEir6nsZ479Dj4O6r5gZgCY7PrdRgS
	 HEVFCBVRMGJH4VFufXcBw/5XtGl+mKdKAGjbckqiyt9Q4LFmw8UIP3gSAmPw7YihndBJM
	 n/coFVVXzotK7zxTJIu7dx/i2aUp2wd8lJ/6OufpmegfOQWI3rrf35gs7yBi6i4ccLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137681;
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
	bh=NYPbAGxxi8mZnQvtm9VEQUQrcsZaEXhSo/6ceWlOKXo=;
	b=00kNBUht/F/z4xOJtQ3mFAbfPlk3qx1Z19zl88qvRYFOLP/tO2YwD1Ubv7pl4bbqSCSc
	 WY4sEBkksPYtN/+nCJ/VKcanF75R7S+3gESz6qvzgPTG2j9mj4Gn5GIY6wnZDEtgtm5s7
	 JgKsQumKPn9/0c9fHkkJe/wpKmWfyrYNVd00aX6GkfvwF2e9+Hi1sWOdpdBvO/cvRkVUm
	 ZUf809KRVM50Xq7le2YC1vaIcqNxK4T4bPn7nAFLZ7Kn3j/cb2rRgrWAjKFSlaJ2d13NM
	 5+EwjvGP0COv3TbccwQ32el5pU7mjRYfWWZysS+nPh/5p2cHPSLI+QgZcwhJyAbW94Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RDeeCQxj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.34
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013034.outbound.protection.outlook.com [40.93.196.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD84606A31A;
	Thu, 24 Dec 2026 18:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RDeeCQxj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qg8LC+c152kjnJOHi0b+FcRxhr2r6yT71msAgrSocNefc2nBNdgIJjlOLIX5m1x+GzqyGnegnLB01eJvs2Eh8HLyKgGi1EKH2x15114BlXoR+gnbCM/VgogWvX+xGHscSCp3zCuGMCuFQX2bPVv2CP4ADmqdMhG0/PpuJl0nAY6TcFnFeeJ9qohR7s0XbKMHtFtQmCp+o0TBay38EozoD4jsTcxJb0r0OAhqJpxDxMS/f5g3oRe4juQegbv3h/usFoESHqLGrS16FW0O+QdbqM5zsgkupKhXFrhdnZHqx6njRgfjAG1jXiAESYJGxYWRXMeGGwx8VikuzL+GfiP3fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NYPbAGxxi8mZnQvtm9VEQUQrcsZaEXhSo/6ceWlOKXo=;
 b=lfAPpe8AvzHwN4DV3iUy9nyeQuq/VyVQKN+8mxTZQUE8RZaLdayajwZKm/L4e/DAaafIzN3G+/ekYeslZHYgRw9bJD9vdfHDDlz+TPih8jgonNYBgAVL3/e6f4kYCvM4sMiyPm+vDWYEx9XkhSmyL2YUhcatUUWztEGPIJfSmstQ29frGbWOHi1+jk8AvK8bxDYHCWQ+NzNO0Wyoc0/YoqIbCjVa8yluTMNOIiClt6vu/kbXJHQEZz4YkJsthZpAKF8adc1/YEF63JwNZgHvWTrGuWH6Lpv7Rc3q0+4pF/nlW9Q0zmulncfEEb5r0YSKsZ3aTGE9wImwlefj23S1kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NYPbAGxxi8mZnQvtm9VEQUQrcsZaEXhSo/6ceWlOKXo=;
 b=RDeeCQxjJeTfwcmYjFT3S07/nhwniHEDWUbeadbWfQ3W7O1KbDFc40/ZozBYAEMdOEmJL6r5ciPy74vzl+9OI/7agGMazL+6pScbXlEphwTqyVjGiFEMyNkLr8DBZjKdowK0e49tYCi++GwsxigA4Dxj5KLa4sPkNMJrV8w7mk/EYe+6jRrU5fEk2UkRiZVEOL/yp186O/6SZ7oH/3hTohZpHT14w3JynUcsAIx5ORaZQ52PhPYI3ZVCESdUY2NiDey0MPou2HsqPcULqBMdFXn4trZu3AFxcy9FTHKT2SXDHLiH76tb6CvraFVXyMBHvg7/0F4QFDyaUnQhFSIblA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MN0PR12MB5955.namprd12.prod.outlook.com (2603:10b6:208:37e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 18:41:16 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 18:41:16 +0000
Date: Thu, 24 Dec 2026 20:41:05 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: David Ahern <dsahern@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	netdev@vger.kernel.org, linux-hardening@vger.kernel.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	co+beaa1ed2d7aaec16@bugs.sh, Ido Schimmel <idosch@idosch.org>,
	Hangbin Liu <hangbin.liu@linux.dev>, Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: initialize ICMP error queue opt_stats
Message-ID: <20261224184105.GB2771656@shredder>
References: <20261222190014.1231546-2-bestswngs@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222190014.1231546-2-bestswngs@gmail.com>
X-ClientProxiedBy: TL2P290CA0018.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::17) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MN0PR12MB5955:EE_
X-MS-Office365-Filtering-Correlation-Id: de007408-de8f-4676-b226-08df61ed7e0a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|261223233116899003|7416014|376014|1800799024|366016|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261009223027099003|56012099006|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	R1PiPYLGxsOBjnZpNBmgSxF1+o0GzaFoy8fgTNy7VdxtAfsQemZOuIE6PN1e3kmRJiQP+H8a6KWtHE1DnLKZd7mwi9InRcV6KMMAEQX36glzRkYqXR1U7HqPsB1IcbBn7ddMvarINEPZKRXsTMAKtF6Wyq7OOohiTLyyAeuaXRhUhVlWKHe+P4dFGhX215omOcBKbsGTxWZuKrtipKX+HMSyDxWk5MG8RU4MFHfh0U/U6sxNnsiQ+y3MWh+jOxw9e4dk0x5RlM/vQ4Xq4tHBGm62j+c/2XRgJ6MYGVxxb+ic7Z0JNlWFJ5gAeKfMIZ57sGAjeB+pTlzZuYpCjp0krMKz4V1HiskyfrStatQNSREQw4EBLzks7YJSm0W2AERiT1hvNDv6UCJ2kUN1/8T3GCqm9JJXWRaIiQdAyS74b+ZKMPanS4/N98l8UiggdPlaRyW/AD78ZUyBqmW2PKRVHRJ9woN9GnY3hpdZdlPfzpm3Jwr9KCRPcBCzEC3yFhwsm9TQ4geecrprL/Mc8XhM6i78l+pEl1GqfnE09VftHx1uK8FDisMDDTU4V9bzxwOI9vT0wcggdQbI595RyI/NcrHyCGmSLG9yWOvlGAzYxCkKWZERcM0qcBADf5edoOt9Eshi0Mu+F/ncOjLVkNbqJSU6HaWQ27CjjxI1qk3s1ro=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261009223027099003)(56012099006)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4p+ou1FN03eO5CEwDNYuK+ZYsSfEuZey4Bc5hWPH338EcQ1w55swV5VcNPzy?=
 =?us-ascii?Q?WuC7JFl+w7mhB0fMlXGiNIV6qT67NuSPD/h2KqvKPbOU/MeIx+xTwYMZdizn?=
 =?us-ascii?Q?qUEXB7bgyultKRnHPndF6gF4Z/EdSoAJ584J+mk6+fReDJSN7gs24IbHEV6m?=
 =?us-ascii?Q?OB/PLq6DWa+HK4R7jJvT01C0Ls4MoQq5ukt/VwtS4lMdoSyftSIvvTgHJAyT?=
 =?us-ascii?Q?mteXUVZKx3PIrFrG6hNEf3MhEP0cyiDg4xZtFwx4PZM8055pF0RJZdzi73o5?=
 =?us-ascii?Q?AuINagdFyaciXQaAm6GtGXyvHkWXYq8t8jcrMjytum61eSO+iKVILf7ULzVA?=
 =?us-ascii?Q?G90V+SLIhHiEfSDrynPXEA7qYkqC4iEXGTzLvnf6/Ds7PcCdDrVrqEbTLG+7?=
 =?us-ascii?Q?LVLgdHVm5RfOggEoxuEPYWsy6VIiCiuy2B0ggaat2uuDjajy7IEgKbnaqx+I?=
 =?us-ascii?Q?YmOV3SoUrXiXawgp+y9J5nmJ85HMcyJGWHqudCf0WQe71JuNumnmlQn9ZuBY?=
 =?us-ascii?Q?NJrIKby3PxPHzBFCAjZG0MY2eO17DT3a6yPvOSkyPT+K1X+mbIRF0kcLXdFW?=
 =?us-ascii?Q?2MaLmh48J4AsfhgVgzaHA6o0NgeX+Y/z8EcJWrLX+dhqmjY0aFCMPvCi6ZCI?=
 =?us-ascii?Q?1h+nmBs+HDsMmjQ4fmevkH40HkRssn20AbwPKjtQYUAogcFcou5WwXtV9KOt?=
 =?us-ascii?Q?VMJWwT06BU4jVSH9sXgN3beOkZPTKx8v0uNtOdQ4d/cRM51P0baNgKQANt65?=
 =?us-ascii?Q?XXi6xseTM7LMtElUTrWsfIi6ZiwZKSzAuOX9ZGrwdgM1LJaTWweemxX+ZJRj?=
 =?us-ascii?Q?Tgu5tHZnSKiyK+UO7ojVvM5h/uJknq4/4zFPGtrdIr5fjD2MT6VtBrrc4D7/?=
 =?us-ascii?Q?tfpddNRHM2dsQetIH4eCllZBbDD78yKzAyXNjKw2uWHgDqRpSst9kLkBC17q?=
 =?us-ascii?Q?5iusn4exp94tzdwxhJkAYxyfx5N19UsoJz5fr9itSgiZJBR7DPAzFvF+01+K?=
 =?us-ascii?Q?Ar5rlwPidFNdygkFsQ4SnXWN6WPybA6Q597wvtbpDRO80JNzUEVkT8/RDrJI?=
 =?us-ascii?Q?/IfLJ1fyEbvnd4Rb3lZNOy5BZPWq97TbnXQIP/gdez//AtJPJ+voiv9jS0Qj?=
 =?us-ascii?Q?sAYV/mx2vJ5El+0zwsne2Z3tfs2BxjVI/V9ItYDLg+6VQLRp3uy+kNJCjWvl?=
 =?us-ascii?Q?HQwdlLoYF7t1INdJ9QRoBFw1bVs0WsVUFLCpafQ8IS7vWMJvQ0iyUxIjZH/0?=
 =?us-ascii?Q?TC0OvYe80vxZuGPcsn1IckkaYkSOquG4z6vhL9Oy/SmDz2HM0HRz3hj0v2xo?=
 =?us-ascii?Q?8zxVWor/OU0ed/Gspr4fqNHvHGzqcHvcziItTyLbYTCGiXVPkgHoGou0fHCI?=
 =?us-ascii?Q?KvClWHAanxZO0EEhadXZvrrt+9x7+jvKfEZDBOorVW6/+WJeG6VSY+CXFlxu?=
 =?us-ascii?Q?5J0uFkRq4eKgU5FvZPF3566SICpqjNwUArYaUZ0zGQdo3P7n6000X4NOLbmn?=
 =?us-ascii?Q?/kREIRwcO4l+9vYUkKk6vaFxRSAn25OmVBk6uAjh3C9xBEhD+Z9NbiH9lauf?=
 =?us-ascii?Q?ocWYlsxwnBRtLnuUa9Tr6NUkwSiHp9W4tF0IP7b2Szfb3jqoytB5D1Do8ret?=
 =?us-ascii?Q?b63uZE2OqjfsfRzt93F7gI6Degska8GyX4tIiFXW+rM077+hIJkN8ZaU0T0Q?=
 =?us-ascii?Q?WDGSRhC95xSa6MEPJLxFMmJx9wuIBe4tkp+JZxZWyV5kGs8k/Rgt2VzSP13R?=
 =?us-ascii?Q?OKR19AnJ6g=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de007408-de8f-4676-b226-08df61ed7e0a
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 18:41:16.0472
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 99HVFssI0PoQAsi15oR+inYJeV+K/KaAQLS32ed4NN23F4+Y873Eyo89JLlzBtp4KkBalVAM4wZYEqjfabteaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5955

On Tue, Dec 22, 2026 at 11:00:15AM -0800, Weiming Shi wrote:
> ip_icmp_error() and ipv6_icmp_error() clone a received ICMP skb before
> building its error queue entry.  skb_clone() preserves the complete control
> buffer, while the IP receive paths initialize only the portion aliased by
> sock_exterr_skb::header.  The two functions initialize ee, addr_offset, and
> port, but leave the final byte containing opt_stats and unused untouched.
> A TCX classifier can leave bpf_skb_data_end::data_end across that byte,
> forging opt_stats and making __sock_recv_timestamp() pass skb->len bytes
> from skb->data to put_cmsg().  For a non-linear ICMP skb, this reads beyond
> its linear head.
> 
> Use memset_after(serr, 0, header) in both functions to zero everything
> after the saved IP control-buffer header, and drop the now-redundant
> zeroing of ee_pad and ee_data.

[...]

> Fixes: 4ef1b2869447 ("tcp: mark skbs with SCM_TIMESTAMPING_OPT_STATS")
> Cc: stable@vger.kernel.org
> Reported-by: <co+beaa1ed2d7aaec16@bugs.sh>
> Suggested-by: Ido Schimmel <idosch@idosch.org>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
