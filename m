Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986794;
	b=SjlW6XCUJKZwa8lpEmfmMHD3Yua/KQIudwT53AA0ihQD/qq9LhDu6PlQCBSnkmDT0SSI
	 OVIySQYYfYnTVhyl/UqLYZbyP+F5EGyJVP8+co23qAfZmOdrCd85nquhBdDHqqg28swVc
	 0jQPD/pdKX/aAP4Ec5xXNF8ghpUAUEdaiUr+fUidWEzfB9R1kc2fEfXwzDJGvcvtNucPo
	 si7G/6hEiM56ZiKGxszriFvFuaG46LXi5YPtYau6/GpcjcYjlEAm6J6YIXqEnHKiR7S5I
	 j+RnZsims0Z35HsS+zkKEXw68KEJjY96nTUeZwLWtcsVAjlI91jKJNjDretrpcERF4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986794;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dT7wrHKBFsq+T7W+OEWul/MMZS89Zyx1LpmMnEV9rTk=;
	b=c9wpRD9cFJ3YokO2ucbLJNzZdvlnelTGLQtOFHiHw+V9SdXEZ9tfZAyJ4vCBLlO7NAZQ
	 10QykUTq72MgCknbN6yPfLRgiMQX8GgQIOyQRSrrhrcq+2ZAl2bv+xj5y0qeKCxhq6ghb
	 GuDOzEIAqMdEPH5BoLkgVhKo7fuEby9rE3b554JZIlI6O6QcqwowjwHkYtAnJTYZIeXHJ
	 7EUHyj0V6KryP0/Crxt8l/TVMF+MzZjP6LejfZlOC6kDdheRoVDza5yzetzeVkBR9k+da
	 Z0BVhCq+Bm0i9m++5vE4WC46N9G9rfSFZFPwcxNL95Jw+Mu+m0Sw1tW5QUoFCni4AZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T9BNuU7T;
	arc=none smtp.remote-ip=91.218.175.228
Received: from mta0.migadu.com (out-228.mta0.migadu.com [91.218.175.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA67606A334
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 00:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA67606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T9BNuU7T
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FFCUYXyA97Dh096PHEY6+cWFWiL5Xm+ITL54fbZUGd8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797986791; v=1; x=1798591591;
 b=T9BNuU7T0kufO+5PlzcsoqGQ7cLL9CKWVanHAZbf30VZZf0bXHmC9W1hBX97b93zXOxp4GHX
 qlAOUCOcKJ6Ygr8R07bzvCcPT44S8/me/DVB8iRndsrumkOYimCcyqDByacftufOjjZ0saDhHu7
 OqbseIY/Nwe1q2Qehs6G8c8c=
X-Envelope-To: bpf@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 107376a78212845c;
	Wed, 23 Dec 2026 00:46:30 +0000
X-Mizu-Trace-ID: 107376a78212845c
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 08:46:14 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Weiming Shi <bestswngs@gmail.com>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	netdev@vger.kernel.org, linux-hardening@vger.kernel.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	co+beaa1ed2d7aaec16@bugs.sh, Ido Schimmel <idosch@idosch.org>,
	Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: initialize ICMP error queue opt_stats
Message-ID: <aysZ1hBbZlQWSDtg@fedora>
References: <20261222190014.1231546-2-bestswngs@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222190014.1231546-2-bestswngs@gmail.com>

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
> 
>   usercopy: Kernel memory exposure attempt detected from SLUB object
>             'skbuff_small_head' (offset 72, size 59964)!
>   kernel BUG at mm/usercopy.c:102!
>   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
>   RIP: usercopy_abort (mm/usercopy.c:102)
>   Call Trace:
>    __check_heap_object (mm/slub.c:8146)
>    __check_object_size (mm/usercopy.c:258)
>    put_cmsg (net/core/scm.c:276)
>    __sock_recv_timestamp (net/socket.c:1061)
>    ip_recv_error (net/ipv4/ip_sockglue.c:550)
>    udp_recvmsg (net/ipv4/udp.c:2034)
>    inet_recvmsg (net/ipv4/af_inet.c:896)
>    sock_recvmsg (net/socket.c:1159)
>    ____sys_recvmsg (net/socket.c:2918)
>    ___sys_recvmsg (net/socket.c:2961)
>    __sys_recvmsg (net/socket.c:2993)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:94)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
>   Kernel panic - not syncing: Fatal exception
> 
> With HARDENED_USERCOPY enabled, the reproducer aborted the unpatched kernel
> on its first packet.  With runtime usercopy checks disabled and KASAN left
> in report mode, the same recvmsg() returned 59,964 control-message data
> bytes sourced past a 704-byte skb head.  Beyond offset 1,024, 58,932 bytes
> differed from the prefilled userspace marker, including 6,288 nonzero
> bytes.  The patched build completed 2,000 packets under both configurations
> without a forged SCM_TIMESTAMPING_OPT_STATS message or sanitizer report.
> Networking selftests were not run.
> 
> Fixes: 4ef1b2869447 ("tcp: mark skbs with SCM_TIMESTAMPING_OPT_STATS")
> Cc: stable@vger.kernel.org
> Reported-by: <co+beaa1ed2d7aaec16@bugs.sh>
> Suggested-by: Ido Schimmel <idosch@idosch.org>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
> v2:
>   - Use memset_after(serr, 0, header) and drop the redundant ee_pad and
>     ee_data zeroing (Ido Schimmel).
> v1: https://lore.kernel.org/bpf/20261111170528.495116-3-bestswngs@gmail.com/
> 
>  net/ipv4/ip_sockglue.c | 3 +--
>  net/ipv6/datagram.c    | 3 +--
>  2 files changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c
> index 90d0b5bee68b..baf90e063ae0 100644
> --- a/net/ipv4/ip_sockglue.c
> +++ b/net/ipv4/ip_sockglue.c
> @@ -419,13 +419,12 @@ void ip_icmp_error(struct sock *sk, struct sk_buff *skb, int err,
>  		return;
>  
>  	serr = SKB_EXT_ERR(skb);
> +	memset_after(serr, 0, header);
>  	serr->ee.ee_errno = err;
>  	serr->ee.ee_origin = SO_EE_ORIGIN_ICMP;
>  	serr->ee.ee_type = icmp_hdr(skb)->type;
>  	serr->ee.ee_code = icmp_hdr(skb)->code;
> -	serr->ee.ee_pad = 0;
>  	serr->ee.ee_info = info;
> -	serr->ee.ee_data = 0;
>  	serr->addr_offset = (u8 *)&(((struct iphdr *)(icmp_hdr(skb) + 1))->daddr) -
>  				   skb_network_header(skb);
>  	serr->port = port;
> diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
> index a6fd6bafe9dc..524e8da31db4 100644
> --- a/net/ipv6/datagram.c
> +++ b/net/ipv6/datagram.c
> @@ -330,13 +330,12 @@ void ipv6_icmp_error(struct sock *sk, struct sk_buff *skb, int err,
>  	skb->protocol = htons(ETH_P_IPV6);
>  
>  	serr = SKB_EXT_ERR(skb);
> +	memset_after(serr, 0, header);
>  	serr->ee.ee_errno = err;
>  	serr->ee.ee_origin = SO_EE_ORIGIN_ICMP6;
>  	serr->ee.ee_type = icmph->icmp6_type;
>  	serr->ee.ee_code = icmph->icmp6_code;
> -	serr->ee.ee_pad = 0;
>  	serr->ee.ee_info = info;
> -	serr->ee.ee_data = 0;
>  	serr->addr_offset = (u8 *)&(((struct ipv6hdr *)(icmph + 1))->daddr) -
>  				  skb_network_header(skb);
>  	serr->port = port;
> -- 
> 2.56.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
