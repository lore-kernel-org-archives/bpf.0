Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702954;
	b=ivIesR9pBDUbxGJ/9Chp7sPQkwKrXOkC90Mk+pbwPYTO92tQeEV7uAC3KGNKv7WbDFjc
	 VA68bVZITwFWVC40+YPibCZlY6JUxC9U+2vlwxfQzcaGg/5kBOcxI3Hu1h3hxTzfXd0er
	 ah4dRo6NdEfk0Cka0MelXG5oq7IsxWjAI09Yz7mFfLdOVZJYWgUIfWL09ymsxhfCEABwu
	 K7HWUAD0pSZi414daSTLeOnHUWRKj4OIIpGUqQm/bN0xhoUDRaCRtIkFeGFnH/y8D+Msq
	 CY9OurwJJM9mQjCT17oiLFw5h5Dy1VpfQyad4jmL0a9p9Q04x8O6zNEh9TiYJnOoi7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702954;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:X-Clacks-Overhead:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=GYjhqhBpVb6fcD/1HMMkfjpveJ/STmeipNXO8s5Scp4=;
	b=kgV0ctEomSM93SSzH8BIarJ5gmkd8ebKbpsKi3k3GAxNsgrWc00KsfrSnRV8roPBf+PZ
	 iuU5luSxb3JeyLwT+bGGw1UNbuZIBd5AawqdBH2rKlNE6YaaYUuZMdD7ulRp9Gv2wXv0K
	 5gkiw4eYT6vtfSJvZDuz9eAnkbioujx+JFsEE/9jQ3/8dIRGR6qhr8h4fU0TQ38+yUwv+
	 pTwHul2tOLoO/3Y5wHnOQGNT5MPyWEtVIiVaiTWnjeu4jsx8CQf4weEf1pOzw1YrnX/pf
	 dYhxviWtw4T8k09Kc3ZzyNo9GsfnMlSn7rU4dooJMx27ZMl1utuPYqaGo4XdEhdeYPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1BnqtX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5723B606A32F;
	Sat, 19 Dec 2026 17:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1BnqtX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92671F000D9;
	Sat, 19 Dec 2026 17:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702954;
	bh=GYjhqhBpVb6fcD/1HMMkfjpveJ/STmeipNXO8s5Scp4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=P1BnqtX1G4EF+TY15e6T4o5uY8wpvcJ5HFN4mis0kjG71fMRJGLkzsZEgE8kShz/A
	 wS6ym6GcHmJ9t6CYb6dxFYG6afWX0ube8zxfCtHKPNNEuEYtCPeAy+YD0pTRigtUzV
	 ah93diLZVSq5R6VOb0F7jqA4qJ/d2qfyCx7oCEQcUjP1iF3USzpkrK+EF4EDjuYd/U
	 O34jmwh1IDoQoUfGDneXNDIFsmwXwKZ3LLs6+WW6DMAtMESJ4fVDGrbw4HS4etoRds
	 Dw9/HfM16+I+d1m3InEPS2NqLAohVEgfbDfpvTBwHCL2fkWiywYjro9hmj9tIH1/eI
	 EoD7u8P+95VHg==
Received: by alrua-x1.borgediget.toke.dk (Postfix, from userid 1000)
	id B4767C169DB; Sat, 19 Dec 2026 18:55:50 +0100 (CET)
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>, Nikolay Aleksandrov <razor@blackwall.org>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Daniel
 Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Mykola Lysenko <mykolal@meta.com>, Willem de Bruijn
 <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
In-Reply-To: <20261219085722.5769a73d@kernel.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
 <20261219085722.5769a73d@kernel.org>
X-Clacks-Overhead: GNU Terry Pratchett
Date: Sat, 19 Dec 2026 18:55:50 +0100
Message-ID: <87mrq1b1eh.fsf@toke.dk>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Jakub Kicinski <kuba@kernel.org> writes:

> On Thu, 17 Dec 2026 15:40:50 +0200 Nikolay Aleksandrov wrote:
>> As Alexei pointed out, the series also needs acks from netdev.
>> I'd greatly appreciate it if someone could find the time to review it.
>
> Yes, we'll get to it during the merge window, sorry for the delays.
>
> Before I read the whole slop, could you explain why you care?
> I'm not super plugged in, but the noise I hear seems to indicate
> that the mprog stuff doesn't actually solve any problems.

With my distro hat on: Being able to run multiple XDP programs means we
have a way to package multiple independent applications that make use of
XDP and have them actually work at the same time.

Lack of kernel support for this is the whole reason I ended up writing
libxdp in the first place; we make use of this a hard requirement for
providing support for XDP usage in RHEL. Even so, it's challenging to
do this in a library, as every user of XDP has to use the same library
(or protocol). And the kernel API really seems to end up being the
lowest common denominator for any BPF-using application, so having this
available as part of the kernel API really is the way to make it
universally available.

> And we already have a pile of LLM-found technical debt around XDP
> attachment and propagation, so this doesn't excite me at all.

I don't think the series changes this either way? The multi-program
dispatch happens entirely on the BPF side, and the API to the drivers is
unchanged.

-Toke
