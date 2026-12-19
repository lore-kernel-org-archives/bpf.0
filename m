Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697875;
	b=PaR4KYe7wai+9oD1mChdHw8nTtAqApjW+FeU1S84ELmf36k0fzBCYHCfNiNRnXMpis+L
	 fEA/YB0Hyp8fJIMvwiiG1hOwKMkOPWj0qts8dPUGIXu1S/q0YL3OzWc4Qdk0egppPTTMc
	 9EY4isWa8JxjoQ1EHFqsJ7gsu0Ov8jcFxdMj39CZiKzsENCb5LHTRUIZu1nhAEDYvSquF
	 GHXYutfPVt+hHcix47FiqoHYACOV9iSS6RUo3iTruCp9zycN2DmnAAKWberTv1lizSPI9
	 WWNKs/KkGyXkUkDtNFuZpCN2eVrAJF/8a5/P+oftDeHWEUod6Mo+i5YUC1KQ67EvCUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697875;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:X-Clacks-Overhead:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=G4YLnqWrXa+753qsNn85nDn+0nRDotjqf6FJiJqFIO8=;
	b=ESZ+gOAl6O2vHm/w3d782tJoFzIM9nGgfSLzLTR/2rm2UXktW45L0JdUTW3piYlyydnK
	 W9B+US3QETpU87P0zG/uzb7XnF023Uj5hyyfkSbFWmF/bzq5+6DKwRexj6befHDftVF7m
	 i1IncMdpORbPlBZkjDf3EOJ15eN4+kKyfMPTgTJlKp7vxQscqMD1FBJNjDpo0023a6giN
	 bv9pE5yZh52k09M4yUDgyX/5HtDhZ9m5ozurYDUUo8mkak8Q5PxQ5mpQ1PaZp0AigG7ch
	 FTztaopj+QPvpEe3DvphVjYZz3cTl7oKwkEl2ZMc9E8r2AB58kEmGBKxThPDDMAON+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krgbvpve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156DA606A332;
	Sat, 19 Dec 2026 16:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krgbvpve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 882B41F000D9;
	Sat, 19 Dec 2026 16:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697874;
	bh=G4YLnqWrXa+753qsNn85nDn+0nRDotjqf6FJiJqFIO8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=krgbvpve9oJwGr6f9LLFwkimBdKSCOs0UaZbMaa17vGnUCJYLYMvb8dcNSkwy9JGW
	 OOfF73/ep1sEz1MFXZXrhvsyczIw1B3O+P4p5X62wztOgi6EFDulhbK2mVgIDFrA0v
	 STGNDZIOg5O8bsYcARnITfNOS9p7liD3qdFXdHYwbdYfoZq6LA/aobeURm8BOzVlWw
	 gvnUaUyDRNMLSA/12cpz9cfvDVEcB7YmFvZj7qCaU8gPAblHYLxIe9eaEp9yA0Mez/
	 4tT8pc4KgkH/t3ZuB7GBujNPhTiagGdUHgwHe4Ho3oL26p24Z2fEh432kKHJay6an6
	 Ik99NRuXHtIdw==
Received: by alrua-x1.borgediget.toke.dk (Postfix, from userid 1000)
	id 37228C169BB; Sat, 19 Dec 2026 17:31:11 +0100 (CET)
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>
To: Nikolay Aleksandrov <razor@blackwall.org>, Alexei Starovoitov
 <alexei.starovoitov@gmail.com>, Daniel Borkmann <daniel@iogearbox.net>,
 bpf@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer
 <hawk@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, Mykola Lysenko <mykolal@meta.com>, Willem de
 Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
In-Reply-To: <cc251f49-1955-4448-ba5f-a89f4e06e225@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk>
 <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
 <cc251f49-1955-4448-ba5f-a89f4e06e225@blackwall.org>
X-Clacks-Overhead: GNU Terry Pratchett
Date: Sat, 19 Dec 2026 17:31:11 +0100
Message-ID: <874ic9cjw0.fsf@toke.dk>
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

Nikolay Aleksandrov <razor@blackwall.org> writes:

> On 19/12/2026 09:15, Alexei Starovoitov wrote:
>> I cannot say that it's black and white,
>> but keeping XDP mprog consistent with tcx and netkit
>> does make sense.
>> 
>> It forces each bpf prog to think of multi-prog setup.
>> At the same time XDP_PASS being 'pass to whoever is next
>> whether it's next prog or net stack, it's fine'.
>> Also makes sense.
>> 
>> I'd like to hear more pros and cons here.
>
> Well, there are a few more, but from my pov most important would be
> security - if XDP_PASS can mean either "deliver to the stack" or "run
> the next program", the program loses control over what happens to the
> packets it passes. Today XDP_PASS is final and guarantees that the
> packet reaches the stack. If it continued then any program attached
> after an ACL or DDoS filter can drop/redirect/modify the same packet.
> With explicit next we don't have that ambiguity and the program
> decides which packets later programs may act on.

The "security" here seems a bit hand-wavy. Secure against what?
Attaching an XDP program already requires CAP_NET_ADMIN, and anyone who
has that can interfere with the packet flow in tons of ways. I don't
think any guarantee is implied one way or another, and "reaches the
stack" is not a well-defined operation anyway. The exclusivity of
bpf_link attachment for XDP was never a guarantee either, it was meant
as a way to avoid applications *unintentionally* stepping on each
other's toes.

The integrity of the packet processing of a given system is a property
of the whole system, which includes the full list of BPF programs
attached (including program types other than XDP).

> By the way the same ambiguity also breaks position independence - the
> same program would mean different things depending on what is attached
> after it and that changes every time programs are
> attached/detached/reordered. With XDP_NEXT, XDP_PASS keeps its meaning
> in any position (i.e. every ret code means the same regardless of
> program's position in the chain).

That's the case either way; returning XDP_NEXT has two different
meanings depending on where in the sequence the program is attached. And
another program can also be attached *before* any given program,
changing its operation. This composability is a feature as far as I'm
concerned, since it allows flexibly building a system's behaviour out of
independent parts.

Those independent parts need to be composable so they don't step on each
other's toes, of course, but again that is a property of the full chain,
not of individual parts in it.

-Toke
