Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592487;
	b=2h+M1sqyyQie3MKXsAJyXe/bIUAL7ZgivXvv9DPMvHN50tBQ/SfnodM7pR2AfG1vldNI
	 qLxRSjgLljJ8AuGJ7LAettARvHor0CrAEFnbJhxad6J/gFjCr51aEF8JGevBOzS2/9jT1
	 oba7aIMbUJIY+uUTzc1Px/Rc1D549MfiVep9n4N3ORrla6oNXgKjBogRABow9Mx+jXE1f
	 qBIZvcTl0xW8Of4zG2eUuMjJt+2DkFHI2RNgc35XwDoVOd2pNyqac8x56QMP1rt1TbppX
	 q3854cOCFeL19Y6NswxWyWoAWUvoX5VBN1+jD2dHgYA7zodmOYZYxsKlb1CnvTPnuhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592487;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qk65qj/oJ4Ni6j4oij4WtOTmuWXRH8Efd9hrgICJY2w=;
	b=I/yk3t6lCDqJKbuTbBnygEfesFdPrmShg835E4MoMETJXWEh6fKJcj2KwfvA6O9PjiE7
	 tKBXJuSL0gwnJOLaqlP7ro8VBltTrDR7df/IXfEfzegOXvvRVjx2ZnvSa/NutdE6ya+zU
	 PRmL2pAKIpFzRpHjb8cpSXRYXvErcuaJi6EY8Km6wxTgKspGeG6A/0p6KdO4TWyMXl8L1
	 d+kQx4OYtE48NjoeEUnHu4Ubhi7zIfQ6fMdPbACQ9AJHuenmbxIn+PB8em63esY+fOq7h
	 viMLfTGudPwuCB47r2eHyQNp77wwwsWzdHPZJWBUQqNA8KZ5hdnmvPNIGM/PyMCMIpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcwqGqaO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DA4606A31F;
	Wed, 30 Dec 2026 01:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcwqGqaO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A481F1F000D9;
	Wed, 30 Dec 2026 01:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592486;
	bh=qk65qj/oJ4Ni6j4oij4WtOTmuWXRH8Efd9hrgICJY2w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RcwqGqaOGcE7sjriCAz/C3xERP+vLh6GCu7FCC8RPD5reysGNcJYeuU3uKNFmo5g3
	 3/WKj3zwSy6NxJ+1WRYJEuKEgpA5Zf8P4wB0afY/naxY3fGnqnabAtYCqfzoolRFGF
	 j0B5ozO+zOxiRTP/sSBPCFLi4LLxYZvTe1Rh2r+h+p2nwVmZXwZ8WBJ7rGF42mDe7D
	 oQGvU9+K3TsNW8lxuZyYxk2KV0JJjasA2s1AzyHCLNcbkGKXNknJIRV5lRQguY83yW
	 WI2gR+r9QnK8xeB+/h1S1dJCzSPNA9YDWvViw+2XWJc0WzRAi1IEPT/0kVLIDoX6PC
	 3QMFg4QLVolRQ==
Date: Tue, 29 Dec 2026 17:01:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Ahern
 <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>, Ilya Maximets
 <i.maximets@ovn.org>, Jiri Benc <jbenc@redhat.com>, Edward Cree
 <ecree@solarflare.com>, Edward Cree <ecree.xilinx@gmail.com>, Jesse Gross
 <jesse@kernel.org>, Julius Bairaktaris <julius@bairaktaris.de>, Hangbin Liu
 <hangbin.liu@linux.dev>, Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Alexei Starovoitov <ast@kernel.org>, Daniel
 Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, David Lebrun
 <david.lebrun@uclouvain.be>, Alexander Aring <alex.aring@gmail.com>, Nick
 Hudson <nhudson@akamai.com>, Max Tottenham <mtottenh@akamai.com>, Anna
 Glasgall <aglasgal@akamai.com>, Mathieu Xhonneux <m.xhonneux@gmail.com>,
 netdev@vger.kernel.org, bpf@vger.kernel.org, ipsec@lists.linux.dev
Subject: Re: [PATCH net v4 0/6] net: clear stale encapsulation metadata
 after decapsulation
Message-ID: <20261229170125.6debbb0e@kernel.org>
In-Reply-To: <cover.1797722463.git.kyuwoncho18@gmail.com>
References: <cover.1797722463.git.kyuwoncho18@gmail.com>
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

On Sun, 20 Dec 2026 10:19:58 +0900 Kyuwon Cho wrote:
> - xfrm: new patch 6 for tunnel-mode decapsulation in xfrm_input(),
>   reachable with the IPIP states that IPcomp tunnel mode creates
>   (Sashiko).

The Medium severity comment on this one looks legit. Please address.
-- 
pw-bot: cr
