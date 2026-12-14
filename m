Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289756;
	b=F05U7GBnyWnziWXTSLay5aZyEwZjVCyPc1FIsZtqmgpcAmu05EZEh213wdvIPvmVg1v4
	 nfzFsw2HZnxg4wBcM2Mhm4gXBIBMBetFJuGL47eAh96D/S+41BqzzFsf6J2bz+NRCR/Qk
	 KTTiOYyJPT4BO2Q9xQr337joFQKRGMcAcax0zstfaSnXquOKcGfRf1CWdqpMxqAqyNqfh
	 8ios8JBly4PzIDGe0iE7uN+WSx9kawNRm8UXKn+lrQRvOU7IXL4m/mcGEyMPETBA1BbAI
	 waYuYES1xR+39j6fCfglfyqaiKzAq2qlddfe57km6S+pLWqIKGVCYHuDgk12YvKA6Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
	b=uBWZzeK3I7XtfP/xyDZwEXG46MCX0bNAkssoeeqMqZ4gVB9+jVIs4rc5ztGjhtySJCGX
	 8JvgPvNoD2hMG74RLWVYllZ9iLcNEIIbUjQwzSAAtZSoAr71q007ZZUn5LFrzFc0YqoaE
	 NTWoEQ4iwUVVxmSdaB8WE2gFxmY30a59PjIHg4IhK/IoLIwhDaIxP/Vj+HzfEesnAJ43K
	 w3O3EkjoghusxVSFgBUrmWCEN1ItLEVZ5RXBSLGAuBLSaL/rY+u4yg0zn8ttZ+8jqZ9MG
	 f1VHVcR+hqWFCoPOPo9p9B1l4nJi+9gpbBLAkffbvoNyFwMO3SzibQey8euuXJhoBhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=hFSiT95m;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD92E606A31F
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 23:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD92E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=hFSiT95m
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5588e01920so101983466b.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797289754; x=1797894554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=hFSiT95mAbc7g6hC+bjwbyT1tL0qSg0KQqzW3KYQLUQdVdBMlzmaYKVT6HMWywKkGC
         lK2q8OJtRoFdU2YnaXq5qhwK8i7eJj7dm62DFydxpAFDhqimQvZqOQHm1pzHEy8EAOPt
         jrbYWrnh4EUjBl7g5ZRuKausf++Ei0tGdb67s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289754; x=1797894554;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=AExsdqQtl9H4qvgpqbjsNszVxI0Q6lpDBCdy+IEkSOKdg9pJPAMFWZMUuf9V9VzSXq
         fgrqWvd8HBv3WqCZsViwpBye5OVe16x+wotxJ0b5sfPNIQ0AJ+iQhrhq1Q8LmU8YXbhk
         NixO0WEM5Tmn+8OuI3cwOCrSAReiB/kIuxxjSzFFPwWgwz1XypPCgp5oGCy5Vd2gweDk
         B+fMweidx3Qz8tXann7fUjxVJzgLXyptjukh8dhiuJ1SZ+rFx25o/DFcpKCmacmOeQ2K
         sTp1V380w/mekSGwMK0FP/x0lAwT0kT6Zgx+7tSAAhvQNX3a5qQ6QMHVCE3saldo6i/2
         dyKg==
X-Forwarded-Encrypted: i=1; AL+hErGQX/mhiHfNI/uXgkD1w1A/H4SeeXfzi08Kj2O7nKhLn1usQQ+k9ePqXpbWZWfIG7lGckI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mJrW5V2TaW33MGHxQkghBbFTutI1uOux2iiaugDKW6vzQN0+z
	dlYOhAqCYlutvGzqOi+dw4qEmfA0pzKTqwuhPijmnUEaNYj0O2Q4iKY5KM7TphvPjUk5njtLjLl
	I4WWgkLA=
X-Gm-Gg: AZFdTZeYjvKSy5KV8zr9r+Amt+sRjIWEjkLZsoW/Uz6F9u5RgDjdsy+BO7g86PX6N9i
	mlmOLmAo7i6BmHghftlXMn/etcadXtPS48djzwZ6I3ULNXp+noaFJcGqHl4jgfQzHzK8nNcdHLP
	zLNeepXQ5EPtTeo39EtwYgIIdtu5Ov2VDQ/avu7iSlWaJqUevkI+74I+yuNK+K8uCiKNQqyFbEa
	otJSFYLJ0V6gWN4C1im7ERXlYJ/19PL4nmxHdlPC3dfe5J0pERIPcDBBO+rk1abA++Ae9yVe9+A
	EIrDW+WrvoQ9JI9F0nAhrfLLEf8rKsZCJRoq+d3VFU/vWCYykGWEdZWnrT38neXrB1eoVQyo8ad
	1J5Hpw60kmVBn7jYnBDZCpYYJZj7GymKf+WNLhVN5MeBLHgyvQ+jUgN5JMazAa7ATBiX/RYv4XU
	qhYBgk4c19SxilEAKxfH4wwf2/wP4zA8sgjvmSjHMLoexbTN+wHImL5qD3nk3/TpsWGNf8aWKUG
	RrpPVkx6N4ZTcsTrSURzvXDU62DJqLMphCtdY5D7EJEKzWPLeV1obxSHtC4+kP5uv6keNO823Hm
	8rbKjccfH1JyXyk45h+5XDGY14w9YXCQJsasXgdEWtOw7Jy656uoA20HC0qCTX3Sn5eWnIJyjjB
	AxmmqWEVI6fYF23iz+Hpb4LLB
X-Received: by 2002:a17:907:b90:b0:c55:c0e1:ef2a with SMTP id a640c23a62f3a-c564b36ebdbmr27719766b.24.1797289754012;
        Mon, 14 Dec 2026 15:09:14 -0800 (PST)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com. [209.85.208.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5651115fd8sm3667266b.87.2026.12.14.15.09.13
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:09:13 -0800 (PST)
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso79220a12.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:09:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEhajaseL77Jr0pvNRulnnKdEabNGyNab2tWp/S79a07mkaucvkFJmvmTo77yh1uEo+RwQ=@vger.kernel.org
X-Received: by 2002:a05:6402:c742:b0:6bb:82a:eb9 with SMTP id
 4fb4d7f45d1cf-6c7c5fdb4c5mr292523a12.5.1797289753457; Mon, 14 Dec 2026
 15:09:13 -0800 (PST)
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
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
In-Reply-To: <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:08:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
X-Gm-Features: Aa3M54rrlXzloHepkaK1TiTCyOO6FWyUhzuCTx_wc7LfB3WdzqoVKydby9lXH1k
Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 at 14:45, Christian Brauner <brauner@kernel.org> wrote:
>
> Great, if you're doing this I'm all here for it.

So the first prototype was a fairly simple python script that scans
the whole kernel from the git tree - so you can scan different
versions without checking things out - and caches things by git blob
ID so that it doesn't have to re-do all the work every time.

It takes under a minute to scan the whole tree (ok, my git tree is
always in memory, so no IO) to generate the cscope-like list of calls,
and then a few minutes to analyze it. Part of that is scanning can be
done in parallel, the analysis is single-threaded.

It took your known bugs that you had mentioned, and verified that the
tool found the bug before the commit, and didn't mark it afterwards.

It follows the known operation structures, and also knows about the
special seq_operations rules.

Let my try to make it a bit more generic - right now it was *only*
looking for that namespace_sem -> user access pattern. And as you
already thought, it didn't find any remaining ones, at least with the
normal call sequence rules.

(Note: that tool does not find stranger patterns like the ones we have
where we do token pasting to generate the function names - things that
tracing and bpf etc do, for example)

But I already made it find a few other global locks, notably RTNL:

 - getsockopt(IP_MSFILTER / MCAST_MSFILTER): do_ip_getsockopt() takes
rtnl_lock() and then does copy_from_sockptr()/copy_to_sockptr() on the
user buffer. This dates from 87e9f0315952 (2015, a fix for a
lock-order deadlock). IPv6's MCAST_MSFILTER takes only the socket
lock.

 - ioctl(SIOCGIFCONF): dev_ifconf() =E2=86=92 rtnl_net_lock() (which is
rtnl_lock() plus a per-netns lock) =E2=86=92 inet_gifconf() does a
copy_to_user per address.

 - ioctl(SIOCGIFBR, BRCTL_GET_BRIDGES): br_ioctl_stub() takes
rtnl_lock(), then copies the arguments in and the index list out.
There's no capability check, and the bridge module is autoloaded.

 - With ns_capable(CAP_NET_ADMIN): the SIOCADDRT device-name copy and
the ethtool setters. The capability is per-namespace, but RTNL is
still global.

So honestly, I think that tool is *already* better than hacking up
some random lockdep test and then running things to try to find them.
It found exactly the kinds of things I mentioned: random ioctl calls
(or getsockopt) that may or may not be things that then get run in
testing.

This is why I like a static approach: it may miss call sequences that
it doesn't undserstand when the code is written to be too grotty, but
for the kinds of things it finds it doesn't require you to know to run
them.

Look what it also points out based on reading your notes:

 - exec_update_lock: proc_ns_readlink() copies the name out with
readlink_copy() while holding the target's exec_update_lock. name[] is
already a stack buffer, so the fix is to move one line after
up_read(). Christian's planned lockdep marking of this lock would
splat here first, so he should know.

 - cred_guard_mutex, a regression from this year: 4a9b16541ad3 ("lsm:
hold cred_guard_mutex for lsm_set_self_attr()", May 2026, Cc stable)
wraps security_setselfattr() in the mutex "just as
proc_pid_attr_write() already does". But security_setselfattr() does
memdup_user() internally, while proc_pid_attr_write() copies before
taking the mutex. So the locking was copied but not the order. This is
exactly the "people keep reintroducing these" problem.

Let me see if I can make it something that would be usable in general.

               Linus
