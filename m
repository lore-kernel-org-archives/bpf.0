Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291594;
	b=2BIb06P8B/9F5QTlG2XEtRilm2uP8qloc5de3U6dnrwnnrQz++PljfVGa0Pmnz954TEn
	 k3jM0CA8mz09c1wRVi1SOEapfop7zjN5PdwwYT0abwXfJ4s2zWjvVirOxW7lFZRwx5q1N
	 GUCw9Pzdj+GIsgRAloIjLG2Pa5MupMyNrKtJPTREFRSgXFbq7r987aQvDE3+XkGvvsGAT
	 4prL6e4/GnpbGANCoHtkN/TSj725Ycc0C7W1wvnMPF41Tlc5yGsIw7sglvTFkj6Z/KPOx
	 5rKgcEWo9XOyI6YzJzakOTDjO9EHr9NBkNR5oyfMMImcNrVJODYeFTENJ66CT6P8OCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291594;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SqYMW8pGiaGUAcb6PzarBi31xW2IEEsW/XSYSdC0YdM=;
	b=LnsVer0DwBS4otZT7CL7YVJr31USONeOUVI334Vrt/WGbbOvL6X2ueXcwA01gMXfo+JK
	 H30vDRHqDZGSr/pmk3C4kVtXWn3C6fj6QrNsxHyCzzGyHRhMoYr+vuC6Z7FgaziUpB8Ix
	 F73Yum0/3afiHFFbn6Lmyfod7seRrz6aUFMKJ5urec4uYVoyrPMWysHXW1HybikKWUo5I
	 MxzoAHJLny27Xngtcer0CRUY1iEL9RaLACi5wAjzqmt2f5TAFgCnUsE95bIbpTZcYRUs+
	 yc5FOk5UYFkj5h5ZClr3BbW7SzDfOKiXP8wZ4iSgIoC3mjEVHPPkcRS3Wh/i1ineyDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh1yRao5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57382606A327;
	Mon, 14 Dec 2026 23:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh1yRao5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CD151F01805;
	Mon, 14 Dec 2026 23:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291593;
	bh=SqYMW8pGiaGUAcb6PzarBi31xW2IEEsW/XSYSdC0YdM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hh1yRao5iuxKbJcrN6+fI27hv3tCI6rkvfwYsbK2pIEBuyNjpOM4sjUxEBxRN6nHA
	 qAHEm2PQY61fdq03Atl/S+fWId1wicjCFaH64Xo1FASWZRKI8neOyTIel9SbhahU3M
	 r9qdh8ODpnSi7ckXBO2KmjEftXNsqHJIdtWt3F9IitRcu/IJ02Mxs+vuNZIa74X/ut
	 5027lePN/F2STsyJ4yNzkCnljZBjHwzrEi3gplFUSTPOcowERSQEMJtU4kQbCXgcGS
	 KmPyA0GYU+7QvdyTg7b9a8YUGoHhT++i50fqK7u65IRc4vhFOlUwPL8Jx+MTyPl4zN
	 EJqV66YOtzpXA==
Date: Tue, 15 Dec 2026 00:39:47 +0100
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
Message-ID: <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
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
In-Reply-To: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>

On Mon, Dec 14, 2026 at 03:36:00PM -0800, Linus Torvalds wrote:
> On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
> >
> > On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > > Look what it also points out based on reading your notes:
> > >
> > >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > > readlink_copy() while holding the target's exec_update_lock. name[] is
> > > already a stack buffer, so the fix is to move one line after
> > > up_read(). Christian's planned lockdep marking of this lock would
> >
> > I already fixed that.
> 
> Yeah, the point was not that it was a bug - the point was that the
> tool ended up able to flag it.

Right, nice.
