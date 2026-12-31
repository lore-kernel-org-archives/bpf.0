Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733076;
	b=Pumb+fwfTK4ZskA/VGg/Q7r2luAmpYeia15Tl8pauPeFoc4qyjcvdVR5QA6/cid9cT8p
	 uHd9TQL6hlXbCqnBSYKbv8xdn2JaTjZDuKrzjdgEw0u+EcCfz+44Kx0Hm1xM+WQTANhyJ
	 tou5IOx7Eq9/d0mLqViXQyKxwvX2Whutw4xYqWv4XpFhoOKM2bVniQ8qxN8FXTxUhjyD2
	 gqikXvZtkvqnIiyjooCAjm2C7j8FRzNbZbed1fqv1IXwlhbXs6Wi0ryzmfEkjJ51FvMkB
	 Lo3fLshOLiqSXpljynWkcmF/d9C1noc0pnQkjIkU61JC+S+nQi2FjJ2qBVijMPaGO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CU+lMX8RKh8RV/JaudXwHmljlIB5r6IjOxGtb3ZnmLY=;
	b=Y4c4vNIBKk9orwnOZhjcxpPE2FcUjIc07m8m16eWQo2Equ5XalTeR0rZmdhz1RV2gsxv
	 pruSeTFt7c6UfK7yfb+k6AUhcbcgnmoyfHaqyvVK34BbRdpUKlrYyzmHw+Fmz/WiSQhJ4
	 7zPtaU5HiBKVUkTEQCK4I07pOSex7Bk90G18RRODRiAVo+ANEshB4ehv1o+cXC9nLK3wJ
	 pPVp164ndVck6gXGudtMEjIwFIuIxTXbSIE1W8G7Vt7IxN9gKw+ycZsQxDI99/mySQUq/
	 Nffu9MENaI03kHdHyGSR/Xz17ubN7TslJWr21+WsJDtSLv3rqtRH93NTcVWoFAW3MqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=GfQhSKm4;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073B2606A684
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 16:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 073B2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=GfQhSKm4
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so2445579f8f.3
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 08:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798733074; x=1799337874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CU+lMX8RKh8RV/JaudXwHmljlIB5r6IjOxGtb3ZnmLY=;
        b=GfQhSKm469txXYVmatT6Ddk/2fNZrXh1Fo8/dHF5VD95C5n+xNLHv2aXt/Am14RpK7
         +EkIm1CiKrWNy/rQZEBdRV5LRE+WhR5rBKle0d0yh1nO+1JK1Px1oriFFJZjcoMGW19Q
         SYoBhCMY/wgKMEPF13cmtW0HdxeLk6m+rNA+jlLsdX0Thfsj8dmLWgyGKr/bfQLsFogV
         kD3SSkGUJ6UzTK5CHdukpzJwZ0rKhvOu9pbQWoZauYKXhsyCObDZQZA+OogSRfqNRBTo
         gGtrDqyv8nJHNIC6fSyLGGjzjL9Kz54pZqit3AddO6tgsqPd5OpHOe6n0gFZZdRK9QiH
         qkCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733074; x=1799337874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU+lMX8RKh8RV/JaudXwHmljlIB5r6IjOxGtb3ZnmLY=;
        b=UJDfBZw96mhEdfTbMDP0EnABxwllayuV2+ZjYjp8oSz+LwiJoa4rvUc/dULGnIXPtZ
         x/GyWZ/DXTfHXZ1gi3SJuO0m+7RmNRFI2h2nY7y880/4t2iAu3I0HfZU8fil547AvwPF
         KYr52YX0OKpTpIbfURW9t5CcNaOBtG+7AYSybi9ABjgi9ZpmGMx9+vD/l+VMFHHFGMga
         n2CWM65R9oHpe+AXdN2TxymSu2BaACA/uw40ixOxcybLZybaSewtJmyMmXYBJoHODxtx
         Z1soZyF0lr0rvDfgAjW8vd/phHm9v27ysaqYUs5MfTpItY5HHLi8YT97M8XLMoFQAWFZ
         mtBw==
X-Forwarded-Encrypted: i=1; AL+hErEP9SrJ5JwOQ5gdI3P2gcQTA2DPU4aQ4aYitE45om7kFMDIjlmrbYlLiuCePQ/sD7fqiyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbtRMlTlkpqIjKm1RTvijI3gKFuW6xB6VcIwdvJTya5z1NgrwX
	SU7YiJmPug+P4O9+GjBQa5BK+4nAxXFx7/ODeJF2O2mlnrP5mFy/Fhb4qJXDgUjkCsk=
X-Gm-Gg: AZFdTZf+IArp4aXWvOBaxky0GCALYrxejWBk2hyfVWA3pcjiAMMBYkdiK4oV52MAMTC
	o9FE/PdrMuJYPqI6619YlrERllClSrV78IR42zwovmKJdBg9Y0fvyXN7jpaY+XsP7wJUaTa8xIz
	CKxsS76qkyVC/sDs1JQsEI2Ynlh5PrLZesdT3hcEM3HIl3352ZTAK/gLuO1AS95FvppkMQst4eI
	dTqjoGUf4/EYHpIyIyj20hIUVvhfBiGRUQKe6jdHD+xC8LbJYVOYw4VWBlt3ExUeU55Ae8OSOg4
	KHX90Y98L3Wk6SBmiXtcraSnMTRJbdMxyeHeJP6x+S75JShL7xmZCX0UMXV0eVcTQZoy50V1y61
	YkatqnJBPq462xk3S0zvnKUEH+bjum4zmP4e9GfjmYKsniaHbZU6cjQm6fEIV2L3HHK7qG8ofbk
	v/sgm+8jEKCUhBRGnWsgbHPQZ9X5ELp1F5TBYkL9Hvr6ktA+mq1N2Hi082M6DzMlqV097dM6FFE
	jdzVpFnaZELxdX2sMRfgOmiMF5+VxQsAlZcOcDhIkHkNoq+5kXjtVELYGb3LIwyuhKORsnsjH40
	6GnT8HcBgwIBulf+VI3mKlza8do5walbWL0gh27FVb1Hlm/Xazx9j9btkzilUvU2FBRST8R6wcF
	K
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr308514235e9.28.1798733074102;
        Thu, 31 Dec 2026 08:04:34 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm715971255e9.10.2026.12.31.08.04.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 08:04:33 -0800 (PST)
Message-ID: <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
Date: Thu, 31 Dec 2026 18:04:31 +0200
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before
 forwarding
To: Nima Shirzady <shirzady.1934@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, bridge@lists.linux.dev,
 netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261231153734.410780-1-shirzady.1934@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/31/26 17:37, Nima Shirzady wrote:
> bpf_sk_assign() can attach an RCU-borrowed listener to an skb at tc
> ingress. Such a socket is held without a refcount and is only valid
> within the RCU read-side section.
> 
> The bridge rx_handler runs after tc ingress, so an skb that carries
> such a socket can enter the bridge. For a unicast forward, and for the
> last port of a flood, __br_forward() forwards the original skb rather
> than a clone; br_forward_finish() -> br_dev_queue_push_xmit() then calls
> dev_queue_xmit(), which queues the original skb past the current RCU
> section. The skb, and its sock_pfree() destructor, can then run after
> the borrowed socket has been freed, i.e. a use-after-free.
> 
> setup_pre_routing() already orphans such an skb ("Must drop socket now
> because of tproxy"), but only on the CONFIG_BRIDGE_NETFILTER path; the
> native forward path does neither. skb_do_redirect() and act_mirred
> orphan a prefetched skb for the same reason, see commit 47a06e426ed8
> ("net/sched: act_mirred: orphan a prefetched socket before redirect").
> A clone never carries a socket (skb_clone() clears skb->sk), so only
> the forwarded original needs orphaning. Orphaning earlier, before the
> rx_handler, would break local delivery, which consumes the assigned
> socket synchronously within the RCU section (br_pass_frame_up() ->
> netif_receive_skb()); __br_forward() is the single point on the
> forwarding arm that every non-cloned skb reaches.
> 
> Orphan a prefetched socket before forwarding, as the sibling paths do.
> 
> Verified with KASAN (generic): a cls_bpf filter on a bridge port
> ingress assigns a listener to injected SYN frames via bpf_sk_assign()
> with no action attached, so the frames continue into the bridge, which
> floods the unknown-unicast destination to the second port with the
> original skb. A plug root qdisc on that port buffers the forwarded skb
> indefinitely. Closing the listener, waiting out the RCU grace period
> and then releasing the plug frees the skb afterwards; without this
> change KASAN reports slab-use-after-free in sock_pfree() from
> skb_release_head_state(), with it there is no report.
> 
> I investigated this issue with the help of an AI assistant. Prompted to
> sweep the forwarding paths that can carry a socket prefetched by
> bpf_sk_assign() for ones the act_mirred fix did not cover, it identified
> the native bridge forward path and drafted this change; the KASAN
> reproducer described above was also written with its help. I reviewed
> the analysis and the patch, and verified the fix on a KASAN kernel
> myself.
> 
> Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nima Shirzady <shirzady.1934@gmail.com>
> ---
>  net/bridge/br_forward.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/net/bridge/br_forward.c b/net/bridge/br_forward.c
> index 321e634955..e2d70637e3 100644
> --- a/net/bridge/br_forward.c
> +++ b/net/bridge/br_forward.c
> @@ -14,6 +14,7 @@
>  #include <linux/skbuff.h>
>  #include <linux/if_vlan.h>
>  #include <linux/netfilter_bridge.h>
> +#include <net/sock.h>
>  #include "br_private.h"
>  
>  struct br_fwd_dst {
> @@ -110,6 +111,11 @@ static void __br_forward(const struct br_fwd_dst *fwd,
>  			kfree_skb(skb);
>  			return;
>  		}
> +		/* A socket assigned by bpf_sk_assign() at tc ingress may be
> +		 * held without a reference, don't let it leave the RCU section.
> +		 */
> +		if (skb_sk_is_prefetched(skb))
> +			skb_orphan(skb);
>  		br_hook = NF_BR_FORWARD;
>  		skb_forward_csum(skb);
>  		net = dev_net(indev);

No, this is *NOT* a bridge bug! Sprinkling these orphans in various drivers is absolutely the wrong thing to do.
BPF sk code has no place in the bridge whatsoever, this must be fixed at the root of the problem,
go and fix it in bpf_sk_assign. You can check my bpf sk reference patchset, it can be augmented to
fix this too. This patch is also wrong, but that is even besides the point, I'm guessing you will sprinkle
these in OvS, macvlan, nft etc next, which would be wrong, too. 

Nacked-by: Nikolay Aleksandrov <razor@blackwall.org>

