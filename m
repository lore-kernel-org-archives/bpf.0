Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744857;
	b=RS4UJ3iSMVXb3SPYp7ZMmSw1USMgZkFKGT2maNTJsV5LGxnyIcUrTgKWfRBDo0+H7hae
	 yXSuUIz6eqksb33ri6/LEtJGBkp4Wi5IttkIclF0FS/Sw0/CoT0Ie7Zmv2o2Kh0fd6GhL
	 qFY4B9MHvRFUcHFxDZdpb86L4xQJ5UdBgRPyy+quu9CCOsHPl+Cqh7qNMAnP0qV0Djoyy
	 TeKtUv00fcXIcdccjqxAUZuzT++nIhXSNH0nJx93rvVPTbyL/gFMZ7JCuxPR4ETNffyGj
	 cn72MU9QGD01ZtgRDYpp06eBIVHv6G0fiZz/eYvwKJrHLTredudbcVRubqH15BbNE9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744857;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DwPfVUjekbrLkZYn2Cj0BT9sbdNqwm8T3BQEKoWYfBk=;
	b=aPxYz3hWD0jw259LD2kYU4C1NXFdZaYzSRof/pSrvRvfdSz8VPWhqOiTKlcjG5yYnyuC
	 qEQ5pEYMa6jWe73uQJXApr2h0SZTG9Oi6c16PPcosHBmSCljFsBtH3CgS7/HXsaWVzGa4
	 solQNVdwTqbRReKwMoW7TDGIo5pQHVwp8GhG1kb8Q7Q9gz18DdwKwNWOmr1FBQYh3Are/
	 T6uykn1Vn9+TmEQl0gkLwhtLa5G9njM9R0MSkr4Mujq8FE9aod0iPa3135Ehqs8zBUBUq
	 F0gg/RP1mmZQdm5DQbSfiSxQifYCSktHqvJSvwQa9hvYFu6Y7DGQ0Np/U0y9a1IQETQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7tKr1GR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4528606A31F;
	Thu, 31 Dec 2026 19:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7tKr1GR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A11B1F000C4;
	Thu, 31 Dec 2026 19:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744857;
	bh=DwPfVUjekbrLkZYn2Cj0BT9sbdNqwm8T3BQEKoWYfBk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=N7tKr1GRTY6sKdqhTpX7xz4mP2sxTTN8xRWNOMtj9S8WI7lVddpS/sazcATMDCutc
	 fFfOqedKuCTISeicESwN3RJq1Uda5ZAU6S9s3qfNAWCalPz6NoZtCbzCr9uVv/aLtJ
	 1vcX7PPo74JMXBn2xWcWseFvuRCzDkJIdLvEMN6L6rU/A2jNnZOySm8+U4tB5b5x+G
	 WvYFYHNsDTlqSxtGGiFwGMZBU/dM2uk/guXf4xDjMH0bq6YY11L4n24C+TLuJfSkPi
	 U/sBNDZDMyEsl2grPfiZk9SDsAD9u5bjfjOiafc6s/Ljiy6sxiOemW1MxAnLPTSU5g
	 /oV3HzRyflQ4g==
Date: Thu, 31 Dec 2026 11:20:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Xiang Mei <xmei5@asu.edu>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, bpf@vger.kernel.org, co+b15c0f113eb02dc8@bugs.sh,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: bound the header offset growth in
 __skb_vlan_pop()
Message-ID: <20261231112056.1e77e318@kernel.org>
In-Reply-To: <20261224200247.3827792-1-xmei5@asu.edu>
References: <20261224200247.3827792-1-xmei5@asu.edu>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 13:02:47 -0700 Xiang Mei wrote:
> Each __skb_vlan_pop() advances skb->mac_header by VLAN_HLEN, and nothing
> bounds the number of pops on one skb: ovs_nla_copy_actions() tracks the
> MPLS label count and rejects an OVS_ACTION_ATTR_POP_MPLS once it hits
> zero, but it keeps no such state for OVS_ACTION_ATTR_POP_VLAN.
> mac_header is 16-bit, so at 65536 it wraps to 0 while skb->data still
> sits 65536 bytes past skb->head. key_extract() then stores the truncated
> offset and pushes skb->data back to skb->head, so skb->len covers the
> uninitialised headroom and an OVS_ACTION_ATTR_USERSPACE upcall copies it
> to userspace.

Same comment as 
https://lore.kernel.org/all/20261228181028.072744b5@kernel.org/
