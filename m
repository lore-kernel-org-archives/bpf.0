Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854032;
	b=FAcrB5RFHgyFz91/BlgosRoSL6uRUq8NAdfgWNtsiOoFpXhoUZKwv5d1JWfVZWNdO0hs
	 J5L7nv8B1PRP+YD5YVbcFflMjmhY1bE2vgrP42oNnAuYYWFJ06EuI1/tJrNW2tdidX/af
	 vjN5QXcYXVAlQCCYz0Zzvwyze1Noy/5b/JWw/7p8mc62c9fL6mbDUxEC78W0AqULbFhla
	 jtdPPNzVWN2HUN2gfUC9Y/csbhFHILu6t0FdkqCG3dV7wdDnTo5bGTZ61EEPgYv24c5lQ
	 3xRqhkgYSTJySqPT4BgTmy9eNrj+sKIIElSdLRwTkyPc8LM4+rjXfLE2H/tQc+Ao2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854032;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Content-Type:Content-Transfer-Encoding:MIME-Version:From:To:
	 Cc:Subject:In-reply-to:References:Date:Message-id:Reply-To;
	bh=wtRvugnLTkuZ4IOzc0bZFbsFkLIjgZhAHmwnZC6N8Zw=;
	b=TN1xvX91Btw7dH6yZTf1NE/FXXJdhKeKSow+yQohWJdPh9txJPx0e2K+KzjB/WLhoK66
	 JtvOh33BcO/FFYl6dYd1JnxI5pRlwLNZFwNAi4KOyD9cfltJzNF0xk3aJci56Lx0xmi9q
	 /g3KkUt9RZ5ZeSwOfCKjTtYTHdmH6azv8eK2OqJQXhNgxeCHen2QgM6jfqGg08/FwcAVX
	 VeWR7zTaAMwU301PLJQxuRwSvTwor3mnN1WdrndHHa9yIWqrEmLHwbEfDis5lOY2Dv97+
	 tdnxspK1cET/Fzikte2Ocpldu7cLGbiLOMXRGgK4+LNpF4Gq3zCo343ganJl4oD7FWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=OiGruaax;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fkX4WghY;
	arc=none smtp.remote-ip=103.168.172.138
Received: from flow-a3-smtp.messagingengine.com (flow-a3-smtp.messagingengine.com [103.168.172.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2243606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2243606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=OiGruaax;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fkX4WghY
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id AFC601381B9A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 17:07:10 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 17:07:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to; s=fm1; t=
	1796854030; x=1796861230; bh=wtRvugnLTkuZ4IOzc0bZFbsFkLIjgZhAHmw
	nZC6N8Zw=; b=OiGruaaxugDI4oRZ1+XDe+30Ktp6qjU3iEPHH6B+bKsq+BcgUEQ
	GIhXTrqEqzyS+fa93DwYluArYbeyPccAv7zH7afTNZJ/AkJyR1gsAVJ0rYNda7Qe
	SwKCalk7KWj7Ibfr9jVUu9QuDO6LqF5AwJ/Od0yuwb1APDxg78IXShhjWmR2TZZJ
	AK93nCI51Qq7vZdjO1uFcUBm7BLVnPfFuik3eBdFx+reMTSvOPrSbyTf8jL2O9JE
	Su5/2sCsnAXobXXwl5NxBXFuJeyd6S3M3Bcmopq/kxrx6Sor70meuPu02546/gKU
	wZYVBZCEu+T68OqhfDQ7CvFdiSd6Egl4jbw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796854030; x=
	1796861230; bh=wtRvugnLTkuZ4IOzc0bZFbsFkLIjgZhAHmwnZC6N8Zw=; b=f
	kX4WghY9OOAl3tLCYgrxq/Ln5G1tk4SYXNVMaZIOEqe0lG6YDhni2hkEwVchLhnD
	JEfvmAbJJsM8WtLyr1BuJCOJGYz3MmNnyWjUNr4YQv1smIyl6UA0FTliLgqDiVkB
	EmX10suUFgyMUPj9USCCaxOiBHkVpZGkscmupV5sUNLMdJvxdmYkw54ogxhv1ZFG
	Sao8lL+izVHNb5uILIe3i5zVSVkEQIuVN0eUuZNl9103gSvCyK7aTUtbE6Zvy4hx
	DS6KYDkAVOiBWVxM45IoEDF3ipW5DEEI8sd1UxjnYFDYyA1KVE6D9GhQOM5OcgLN
	ai15PtQNxh0g1X2PlFAwQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796854030; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:RSOoShCVDgBw7koKpkWVl9DV/LucYM3tgOcn8/4TBcO3z/X
	AhWtI7od9GEzONOXQB0rVhW27vqrdMaXJ7ovXI87A9hcqZ6jyMuMSQaMxyln175L
	lWH+IQwR9ZwgsZ+uVpM4Ayf+th8RECvAUOcECBlYPjJxumjEqayy8rvINWGFYnGv
	JBPAHdDht8b5dJawwn2Yhvh825sC0JMmWLZJszwU0KDju99NHP5C1lIDyjCO9DqI
	7sZXGn3h6Nto4oTMHujWE3kW7GyPI0dPZWcFgB3FMZbxlm60Hlv9EJ/SRw9V7PYk
	KU1wXukWkHoWdAxkkPQ1C7TcQANEBG44bMxF5CA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,reply-to,
	subject,to;
Message-Instance: m=1; h=sha256:nEXp1Eie8+0EyIj9iKbFIbyNdLdoGt680cZOhRU4+0Q=:sfsv7Nrg/qlN+20RXvMkQ1xEf26PvBNgS+UFTUWQOQg=;
X-ME-Sender: <xms:DNEZaxnsBSwHT3ZZvRCXsvKOxDOLNwG9nHoOj-mtJT8cuShkJaOdJg>
    <xme:DNEZawXiccw08xe9oSx4ruu5lkCkwV1KxH-QMNGPXtIWyzBqAQBF7e_jWGdRJIfnr
    YLjBF75ES0XM_6oBuLO7M9OjXKJzhze_CBvOO5tV7blcVt9hs8>
X-ME-Received: <xmr:DNEZawJhO9Zvr6JiNV7q9wyA8Yx6vaTfViEzgS_uV5C2BokLhtkwFL0W0qVppg1bfc7PLoBUIQsJUnfmiGtmx570oDTrYJE>
X-ME-Proxy-Cause: dmFkZTFMMN55Cx6RQJnCIqEUyDGqSHZb5C8rtQcBMhopXg3f8hoeXV/W+O8KMhmuIuu2jE
    krS1FCpGn/k2qX+hTmj++mKatQPBEnVfIXSDEeqYvL4PENUvG3z13dutgsqFu+NVW7De4i
    ZzyFuwCWlDbG5efCAci1Nxk6PyhEyqiQ5MwoyyJIEWxzpwKAUa1atYrF6p4s7ReBkCsduL
    5tw1FHCKHo89dSubnGBj+v8k7CeaghGhKaI2BjoAaxQoDPKrHhQRnVTVxneaHD/fCqlKWh
    Ie8G21txsk2lMb7RaChiMJ3SXcpevP4ox0L7icOFuuFCKAf/ECgmXSQdt0uU3Dlq89fgJZ
    /ionjcllz+LnN+QFJ7CWkUADhVjStG2hz1nupGp7nT3EZDZuUmpWz8EsL88LOVx7gqqt+Q
    pHMlsCnT3YMko8Z0xNbnKqToy5rlz7J1axxMjqW6zqVAJdJ2MwwCuYwNmjfd1Cq2F9akiD
    FaN4vzFqUG3t3D1fMkFVnsXr91Izi61o9g7miy1H2IHd+zfxscGBLXoE9++ufrvvcWgIhA
    HjWwytA8yOPZDISEkQORuIa3nJaMCzPg8bAVaybZx6cmz5bghYN+Quqmc7t3jI4zXMRXM+
    ggjwvr1fT3wt1Mjs1JMvAz4Soeb0bQ/scWcfWJHYNaI6JDPbgq7HCIbVcm3w
X-ME-Proxy: <xmx:DNEZa0a2QoiOJb_p_WE_TiyU92P9y35WAkhDusHc_7MqD4Zz66Ib1A>
    <xmx:DNEZa0RzA7PqpfXJZq9NDGpoqRJZaw3Wz87VN5sRRZzjMy112QKESQ>
    <xmx:DNEZa8g84-Syo5_GqWMu6qpRWC9WqntWFC0K5V9JM9ZGKB9g-oKIWA>
    <xmx:DNEZawthXyKIGH2gvV_7jl8kvl3xu1XTLxmstev95SR9heKqgkMLsQ>
    <xmx:DtEZa3HvOBvOl96-Hx485igAMMInmtLxaXu5HMhh475Ce_tNsYfwA0d6>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 17:07:02 -0500 (EST)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: NeilBrown <neilb@ownmail.net>
To: "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: mt4022@columbia.edu, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Mykyta Yatsenko" <yatsenko@meta.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Shuah Khan" <shuah@kernel.org>,
 "Thomas Graf" <tgraf@suug.ch>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, bpf@vger.kernel.org,
 linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, tz2294@columbia.edu
Subject: Re: [PATCH bpf v2 2/4] rhashtable: Don't retry trylock_irqsoff
 lookups with IRQs disabled
In-reply-to: <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
  <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
  <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
Date: Thu, 10 Dec 2026 09:06:58 +1100
Message-id: <179685401843.34864.9496388987957559388@noble.neil.brown.name>
Reply-To: NeilBrown <neil@brown.name>

On Wed, 09 Dec 2026, Herbert Xu wrote:
> On Sun, Nov 22, 2026 at 07:25:13PM -0500, Mani Tofigh via B4 Relay wrote:
> > From: Mani Tofigh <mt4022@columbia.edu>
> >=20
> > The rehash links the last entry of a chain into the future table and
> > then unlinks it from the old chain.  A lookup that walks the old chain in
> > between ends in the new chain and retries.  A caller with IRQs disabled
> > can run inside that window on its own CPU, e.g., in NMI or in a kprobe,
> > and then the rehash never moves on and the retry never ends.
> >=20
> > Don't retry for trylock_irqsoff callers with IRQs disabled.  The lookup
> > moves on to the future table, which has the moved entry and all entries
> > moved before it.  The rehash now stores entry->next with
> > rcu_assign_pointer(), so a lookup that walks into the new chain also
> > sees those earlier moves.
> >=20
> > Suggested-by: Mykyta Yatsenko <yatsenko@meta.com>
> > Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
> > ---
> >  include/linux/rhashtable.h | 11 ++++++++++-
> >  lib/rhashtable.c           |  6 +++++-
> >  2 files changed, 15 insertions(+), 2 deletions(-)
> >=20
> > diff --git a/include/linux/rhashtable.h b/include/linux/rhashtable.h
> > index e5f5b9385cc3..746d62978215 100644
> > --- a/include/linux/rhashtable.h
> > +++ b/include/linux/rhashtable.h
> > @@ -638,6 +638,15 @@ static __always_inline int rhashtable_compare(struct=
 rhashtable_compare_arg *arg
> >  		      params.key_len ? : ht->p.key_len);
> >  }
> > =20
> > +/*
> > + * A caller with irqs disabled may have interrupted the rehash on this c=
pu, so
> > + * its retry would never end. It finds the moved entries in the future t=
able.
> > + */
> > +static __always_inline bool rht_lookup_retry(const struct rhashtable_par=
ams params)
> > +{
> > +	return !params.trylock_irqsoff || !irqs_disabled();
> > +}
> > +
> >  /* Internal function, do not use. */
> >  static __always_inline struct rhash_head *__rhashtable_lookup(
> >  	struct rhashtable *ht, const void *key,
> > @@ -670,7 +679,7 @@ static __always_inline struct rhash_head *__rhashtabl=
e_lookup(
> >  		/* An object might have been moved to a different hash chain,
> >  		 * while we walk along it - better check and retry.
> >  		 */
> > -	} while (he !=3D RHT_NULLS_MARKER(bkt));
> > +	} while (he !=3D RHT_NULLS_MARKER(bkt) && rht_lookup_retry(params));
> > =20
> >  	/* Ensure we see any new tables. */
> >  	smp_rmb();
>=20
> This appears to be unsafe.  The reason for the retry is when an
> entry is removed from one rhashtable and re-inserted into a
> completely different rhashtable.  It is not due to rehashing,
> which is already handled by the future_tbl lookup.

When an entry is removed from one table to another, it is fully removed
then fully added, so a retry will not see the same entry.
Bit when an entry is rehashed to a new bucket in the same rhashtable,
it is added then removed, so a retry can see it twice, which is not
good.

It would be good if we could detect which had happened.
Currently the NULLS marker references the bucket.  I don't think it
needs that fine granularity as moving between buckets is not supported -
only between rhashtables.  So we could change the NULLS marker to refer
to the rhashtable itself.
Then if walking a chain followed a rehash to a different bucket, no
retry would be attempted, and none needed.
But if walking a chain followed a movement between rhashtables, a retry
would be attempted, and is always safe.

Unless... what is an entry was moved from one rhashtable to another, and
then back?  That could avoid a retry that would be needed.  But I think
that can already cause problems, so it isn't a new issue.  Maybe we
could document that that moving out of an rhashtable and back in is not
supported, it at least not in the one grace period.

>=20
> The change to RCU_INIT_POINTER on the other hand looks like a bug
> fix to the commit 46c749eac979c0bf280f760971367e9babe4d05f.  Perhaps
> it should be split out into a separate patch.

I can't see the need for a barrier here.  But I might be blind.

rcu_assign_pointer() is about making sure that changes to the object
being assigned are visible to a subsequent rcu_dereference().  But no
changes have been made to that object since the ->next pointer was
updated from a NULLS pointer to the head of a new chain.
So if a chain walker doesn't see those updates, it just sees the NULLS
pointer and stops.  This is not incorrect behaviour.

The justification:

>       so a lookup that walks into the new chain also
> > sees those earlier moves.

seems invalid as the lookup doesn't *need* to see those earlier moves.
They will be seen when the final bucket table is examined.

But feel free to correct me.

It might be worth documenting why RCU_INIT_POINTER() is sufficient, if
we all end up agreeing that it is.

Thanks,
NeilBrown




>=20
> Thanks,
> --=20
> Email: Herbert Xu <herbert@gondor.apana.org.au>
> Home Page: http://gondor.apana.org.au/~herbert/
> PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
>=20

