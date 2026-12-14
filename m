Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281593;
	b=DiEh61oH9Sp9o+X0596x5q+BaC/GE1BA8McR3GczYun/YJSPvu+J/pAbaPIYLHNT/MKF
	 0mDlgjA2PNrBUZkGnqMLUO+ub/ItWi7EJMa62fupulPzGT7NkIBtI0oTXm1pzOR+qrbTz
	 JhAtMYrmrkigY1DvFkmU0/1FODEA5Q1T0Ns5J2zpk9Rk7pIyphGV09tZSXRDRY9FDeUHw
	 DePO03cvbXu+BUa/PcWD05b8W7q713S+rU10lSXfaikwR+V3JkdQITOootAJFKsRQXtBE
	 zOM3Z6/8eb9u6lX3Vh76nQpxQu64+nfwkysrcxpzNRIuuiiVo14sFUFJcr58wCTY7SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281593;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=foTvaFFqBk53HoKXoQjNbEcDhWbrlSlY0Up572Zbb4E=;
	b=qZXT3Jvl1mS9EFQcbSQ8KxZU7jVphMyMGBq0D5gQ+z2EHwBEoXeZ9JwaCmL3NLn9goLP
	 uFH8Z3YmAuwiVjt9pOlEQWArkMdcsIJExlRwMq4+tajFwaDQusKOx0hgR6+zoC7YICZrS
	 csxGyiX1FawrYkckJ0U3M5685467UqOTN1GaTGQYqw3bqA32xccBCj5NwU357/buaZIRb
	 0HTSSE5m0/ijpDJ8sz/5pfNNgxvbW24UEGeVZQ5kVLJ/SJz9ru+dCiNqOcLL+TBXiCLN7
	 Rx9pQ/oI9lQItEjxMUQB8t2AYv80ZHEq91w0KbNqj/LnRbTQGksKRTs4kpMTrChjlnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6xj8BwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E69606A33B;
	Mon, 14 Dec 2026 20:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6xj8BwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACEEC1F01565;
	Mon, 14 Dec 2026 20:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281593;
	bh=foTvaFFqBk53HoKXoQjNbEcDhWbrlSlY0Up572Zbb4E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G6xj8BwHsYOmvr8zwfU7oBjTT73LHuWM8TYA0g65xE6A/mgaza/ppGGyMmbYr9WN2
	 rXoZiQL8u0hEfIOdG9kYAHfKIGQDv0T0sjJFBjads33+AIk2npzCdKpKSe9r96u+o+
	 snw7hg68UQ25c/d0ZXHRyCoLhXwRPN1B4l8h7DTvSnIFqN5WId00dI/uIop5w3BiXa
	 dtjOAZrTNacrkT7qqIA+m8NfuQERPBZBBeGinLNy0rQv3DVkNGOH3ES+dX50MdpoXr
	 QQ15eQqz/Pl1Cir1DuJ3OVkYSx4NvoyWuftHS2+V6uI9OGdl1P68oJbPUjtBcxu2Pi
	 eKivZUEpFeurw==
Date: Mon, 14 Dec 2026 21:53:07 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>

On Mon, Dec 14, 2026 at 10:52:39AM -0800, Linus Torvalds wrote:
> On Mon, 14 Dec 2026 at 10:39, Christian Brauner <brauner@kernel.org> wrote:
> >
> > I'm not attached to how we solve this. This was the most obvious
> > approach to me but I'm not a lockdep expert. So guidance welcome.
> 
> Honestly, I'd prefer something that works on a source code level
> rather than with lockdep.
> 
> Don't get me wrong - lockdep has been an integral part to getting our
> lock ordering working at all, but at the same time the whole "test at
> runtime" has always been a source of serious holes in the coverage
> because it only gets those common paths that actually get test
> coverage.
> 
> So it would be really nice to have some *static* checks that don't
> depend on particular hardware or configurations.
> 
> The whole "lockdep didn't know about X" is just one random example of
> that kind of lack of coverage.
> 
> I wonder if we could have our automated friend simply build a full map
> of "this functions XYZZY calls functions A, B and C while holdsing
> locks X, Y and Z", and then just generate a complete lock map across
> all architectures (and all drivers).
> 
> And then statically see "look, function Q  does a user access, and it
> was called from P -> R, and P took lock X which you should *not* be
> holding over a user access".
> 
> It wouldn't have to cover all locks - you wanted to mark the
> particular locks you wanted checked anyway.
> 
> Hmm? Wouldn't it be nice to also catch those random ioctl calls that
> nobody actually tests because they are special cases that are only
> used for some odd thing that isn't run on the test servers?

It would be great if we could get this. But I have zero idea how likely
it is that this gets done in a workable state in a reasonable amount of
time and I'm swamped enough as it is.

So can we maybe do this in the interim? It's very painful to chase after
people introducing more of these issues. And syzbot and so on is pretty
good at excercising even rather odd cases. I would gladly take a
heuristic know and will happily git rm -rf it as soon as we have
something as pleasant as you describe.
