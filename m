Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699443;
	b=vAHyHCV1xaoCgObsB9n2jugSPyuZ4W6XU4pOONnKR+Ba65eFG5grWMpy+OO740xyISUF
	 OBkPTTOYE1+0JZMtNKIgKCPpnJrbQ4jjFzPjeBlvQidBWPlb6cUtlXuJRMxJeEfeQl88t
	 7zyQsjlQQTgAqaVJBEAG7nueiTv3FlHm8/l7dTeyVad0MSFHm5MSTJ8a63d3dWiM0N5kD
	 fVDBkcQfV3mOPx0s1UqNyDuCWzyHovhvEqgrTstn99pLcnKha3NZaFXCGO0jPYOY2up7/
	 LPK191Ls3HW6V3C2HITZqypf+h8GXzKVNQm/jCighMdPdZtpuqm5VAsaHuZpzwpG1OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699443;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ANxHX9h/69QMO7NPMdSBlescxeEC4jpwHm6EnEhz7/U=;
	b=pAVhsOXkPZ24owolU38/LIb/fhUwoIFyiarzG+JV4oOW5xrR9401qNb7WvDwJXiU4TGZ
	 3/xc1wFSMFDZsoKgJ9JgR72EV9x4lMnhYrhNtC30ezfFSl983p0EU3P9Sii+97nMOAswA
	 ZEKRGVrmkXIQmULk5yoxsGM0pq6Tk15iRxpADw1QNcTY5Vkvc3jtbxffxzyJK1t1XscTa
	 8i6gruUZFkEbN0OHK4XqfuYy63bFnRkF1/JDrB7nScsx9k608PLhC+4tqN/L0f/3OnKxI
	 x8jl+l65cmpwqJSR4fs/A0aXmFQGfVPjmh4UH6eQAuBQLI6PWhXq7uPWD6dYp+DzO7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CK/BDaKb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA42F606A32F;
	Sat, 19 Dec 2026 16:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CK/BDaKb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52B8E1F000D9;
	Sat, 19 Dec 2026 16:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699443;
	bh=ANxHX9h/69QMO7NPMdSBlescxeEC4jpwHm6EnEhz7/U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CK/BDaKbZIh2djI9L0MyzdPWVYz4mcdkxv9ihyx2MNZlF5/KB18As3yM8zs6NRWa+
	 GirXRZzAF7o04MhChI5eDqODzc1sgedu1btGrHPWHZfrGgm5WztuXk/Yem4v9pODca
	 CiuWbCFjKFORw7D9WxJoJc/KIW3d/M1Eo5bKgc9PX0fZ0QkZNkLJR559DmeLqV4+PG
	 Ei/DPe62TxaVvW5p1JqkxiTWqFXT4SK0L5ejGMUahrSL1sZmDFOYCqMQGuoFVvI6xS
	 /IjLNUj7kXoSxxDSSFg1BODD2mBh6NXthP2Jt1OFMp+XTxTiYuEc+N32CfgqwT+xv/
	 4+Me9cRX6J+lA==
Date: Sat, 19 Dec 2026 08:57:22 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Daniel
 Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Mykola Lysenko <mykolal@meta.com>, Willem de Bruijn
 <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP
 attachment
Message-ID: <20261219085722.5769a73d@kernel.org>
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

On Thu, 17 Dec 2026 15:40:50 +0200 Nikolay Aleksandrov wrote:
> As Alexei pointed out, the series also needs acks from netdev.
> I'd greatly appreciate it if someone could find the time to review it.

Yes, we'll get to it during the merge window, sorry for the delays.

Before I read the whole slop, could you explain why you care?
I'm not super plugged in, but the noise I hear seems to indicate
that the mprog stuff doesn't actually solve any problems.

And we already have a pile of LLM-found technical debt around
XDP attachment and propagation, so this doesn't excite me at all.

"We have this in TCX and netkit" carries 0 weight for me.
