Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291379;
	b=uB+g743RgOQUdqu5HV0WdeL3LzRShL0mq5eC1gud+NBWRDOYZ2MhVjMATckiDxoJ6SfY
	 asuw/W6JZYGs7+bfCsMqTuoVkH/J8mDP517IvRqjP3wvTb2MklmaVqfbccRAmANEz52kh
	 aZs2hvwGq/87Oq/WOo67OJGoXyGqpQXWgreW/4P5sK9/r3aKzTjDDnDrxGdY3aOlUVESz
	 wJsVa7KQaGo7N03k8ZebHmT+jbmirX90xh38WrRt1ITBnQT36R4LOq3zZB20+/9kzPM/x
	 Nze5ZGGB8bB5LYy061A+fYVQ5Y9oXVq/Wm2+ni7QQN5D0EgLSs0kY88p1/qUJbhVKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
	b=Dh/hFBwSq9WoNMYmFrspbICASZTwNsCewljd0bCx2p+8ACPIpDkXuHgu0blSqygU3Hu+
	 BCCAnFramSwt4dbjklYfDS+fO/qfsN2rsC8z9QQRUidfqhO+Lid4Uvd74YmQzPTqQSwKd
	 YzcgFcE192dOBhA2Kb32iPndnaOzoWNSjZN5qzeL4tPDasw7byOkcz2v6HXeiRV2iu1op
	 P5I2a0m15FFlMqsLJhy+hh27Dnnb33Vcfiz6nftA/X4nnSEYuWVcphw/6EaelZXknwzqu
	 EtymPxSnzmskLtQ1mpYoUoD4b820l4yQY7LtEIJnJWcSBZh+NohcnrpPoyb1fhF/2ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=FGHhRYxp;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDA7606A31F
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 23:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CDA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=FGHhRYxp
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c530a7692bcso24824366b.2
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797291376; x=1797896176; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=FGHhRYxpwCyDm3bjFPcQ8aNC17egz72Lukcz7f3YlgJfrtEccZWu8aDwl2ORS+KToy
         pu0k5gZB+LbhERbYuIWBfejy8+4yyvzTClqT6Un1Mx+cXsWBHgpMGyQOodit4AvrzXgl
         cLeHNVgcwWLQLy4TOuqxKBLLKa8BgEEMVVjN0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291376; x=1797896176;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=pspzMut1Y40e+Se0y9LcV1ywp9Wke1ckBT+3EDxslh/W81CJmBhU5TlF1A0+2zCYcG
         0E3Vp0oGQCHtTXpS206KxLG+iFiDK95MdC1DHXIECLL/zhJoY1oMbkKOQFCw6UrTYilW
         KYnJ7wyw72MdV4uE4ypfhYGtEtBunred2kSRm1vpd7XGijvzvIA6rwGx950UYUHJMLkb
         F6JswZaOYD2wWrVAT9wPPJUb7BTYK3UWNccgxwSzCb7wl1HT00VZV2BYxIIjqrTMynVw
         e03YDy/afl0Htz7Rm0iey1K1yRAzxGCSj29SPy+UrNfSKXu55jeFdi1l6zL/3RJ+/qcl
         +50A==
X-Forwarded-Encrypted: i=1; AL+hErE8HKU+sPQCWRMHTzCrwT7MSFmB1dG2esvUDDNeg3lvEy4kJMsXrRIzJs41pxJ6f6WJJr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl28uaCfkQn1aMMebI7n0KMzSCUt1qZYRbqK72soJiDObmLr5m
	gm6QHEU71i4JrJZV5HagIQ3WvEGxxNiEqH9w+ftmtpmreNlNtRAH/2kgybluNMq28HaoGyEu5xs
	ika0/G34=
X-Gm-Gg: AZFdTZd1JpOeuScbMjjaF6oAxTkUfIvz4CIuTsDm6r1rAt+TuVsgM/uevtCVFIauYSu
	7idQqvNKcnJ/zX92f5W8JYWBDAu3KnM6pVs2pLqanJ5m1f7efFp6+j+4ULrKyP7m6iG/s/49BX2
	ST0LNYIgGUqeweGrsrsm7dvjLxkjALU47A4SYmQqSBI0ufF0sfUvG5UuezoiFB1vpTPZCgS4ZjH
	wPfZx9/E7z5OkTSsZk3Y/Rc38XU+QijttrfeW58ae1KNJ38fgUjQx3/HuUKTMXs+82Q6JI2R1fO
	D8TCvvRz1Zsv08rcDW4P3H8GHZHQ8wVaFuAG4NDaa/d9ZsZSuqxfRu7HeQNEsQ7IiV98i0+8r/i
	qy1QGS1kkmy52M4tAzAj8B/yvfkesQTQ0goBDadT1wcY6Gtf+ivGEhcGjA1k4rebLJxU1E4/N/j
	6A7B7kDw4r0PaPVl2HjyGWLc1vYbogRLYVXIQaTclTfcMimN7O4+Q/dunLQjCZyXuz+fqrd12bR
	0I/wVLeRFyQzct6FYe1l90wyLY5cbnTRXB6IDqe+SVHl2hPrxXtAYGL49uqdX+u2TONPpOKFgmF
	ga8DXDIXh0dt/YPReSkXV6t65lMaM7HSzzgCtqFpLZ0uwDfY4qMxUxkDGdgD0zSc5aO1WUGRYcL
	0gIU=
X-Received: by 2002:a17:907:9624:b0:c2d:c739:30e1 with SMTP id a640c23a62f3a-c55f3b5213bmr474957466b.32.1797291376673;
        Mon, 14 Dec 2026 15:36:16 -0800 (PST)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com. [209.85.218.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510c51c5sm7019766b.50.2026.12.14.15.36.16
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:36:16 -0800 (PST)
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55410acdb0so25457966b.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:36:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErELQSiPagMOynOuynWSBRp3xONGT0B3iJYMkjEavcAlFfm3kK78CFY8BaRGTPNIVMdGdA0=@vger.kernel.org
X-Received: by 2002:a17:907:c392:b0:c52:4d8d:cdd1 with SMTP id
 a640c23a62f3a-c55f3bf0a9fmr496807466b.41.1797291376379; Mon, 14 Dec 2026
 15:36:16 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
In-Reply-To: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:36:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
X-Gm-Features: Aa3M54qpbs1webEZzH5IISlVBtbSDN59LiXXrckdiqlWO_BGwyIhZG14B2qVPrk
Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > Look what it also points out based on reading your notes:
> >
> >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > readlink_copy() while holding the target's exec_update_lock. name[] is
> > already a stack buffer, so the fix is to move one line after
> > up_read(). Christian's planned lockdep marking of this lock would
>
> I already fixed that.

Yeah, the point was not that it was a bug - the point was that the
tool ended up able to flag it.

All without running any kernel, and without any lockdep hackery.

              Linus
