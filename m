Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796922046;
	b=eCzlX0R2tgySPlpb6UYPX0LTtqnW5++gpU4tYSYzICchJ8q1YcnArT2bbrixJT94vaDm
	 cHoz21pJ83BF1nYLjlnCx4bSPySKcf0kT/MMKxq3kRAUoe9a2ETW4qnvyixMLzFIoXUwt
	 V1kUrdlz2wynll79XNsETXG1JsoHQg07fHazO2vKws/cf87XDyvnwCQtZXvaukRR/zE7J
	 SuRpWjBC+/HxQxVqiZxngNwCyAxSnIaYC1xqa2Q7wl3j4fCuOIAYP3x67cr++13UzLBMj
	 GNcpiEAxSfbayso84dwIe+F+qouQ/KEzOTudQWDpfBodDHLJ8Xb3G3RFBaWltOW/V8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
	b=zoa/vedXe9h4ugkPAZUFFAW27GzoJW8Tr2KRd65S9yb/+ljg3lJUPkvLG42Mpm19pnKl
	 jjIKw6pClHX3vBLaQrohvis30ernERUWloecq3qCv3hYFF0nv1Mp9thVpd+ojdqZuAdmq
	 uQwU+5r4aQM5yxCneKM/f1EMyMJIIVnqgkA6E/qXh+B1gh6lqjK6UWosuP8UGlN3u64jj
	 yyDwUmndsPvTQS6BzhLadQLi/CbJ4qNeDafjiUm0Sce04wFEKP5dIyobFoYnRPWJ+mfpc
	 Ze5sGqx1+RI35VpxXmybSrFsgauFsCIWCCkQl/wYrWuKOnUi8C6mAu8YQYXbywwUBgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mohEFPpa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E33F606A335
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 17:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E33F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mohEFPpa
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55995a9ca3so3758666b.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 09:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796922044; cv=none;
        d=google.com; s=arc-20260327;
        b=jT9bQCIon28ENWK8aayp9XSiCTK42cik3eF6YpsfeT+q2uTB4X4zuoaqnuSu//n5GI
         /sViNjnkP0F2blfPLre3Q3Ub28Xaeg/9+hDTrOj3ly8z5wWLjUogcDqk2VN5WHdkbO8s
         id5/zQHPZ03MqPik+m+MNPGSMmbzGBL9ghAOzbedA51L0HrNo34kQAcG3GyLSWiCo0h9
         6rG6r8uI9yARqj40qShFKC4QNjdeyTHnSYpSxNCJ9mPWnBYlKsudjl77reLRA0UywJRY
         IRMN+sQ9XM/RdayS6VXxr4QJuBCawcs5LN2PhcyRJc5pqMHEdEK7UzTMQnqL6+BXPtI+
         s5YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        fh=HSe0Kp6BWGp9mRLINam0Vmv7fyItiFL5a099APCsePU=;
        b=YFZANMIPp5uWfShMiw6/pzM29hPzskXBrX14eO5SH/OeQzcFETiw8Rc7kzDb+CRqoB
         d7iHRZM1D5eRCa+Hb5iIVpfviOm6wNUFiBNuXQ4IHxTtIbyoHlRoIKRE30rXv4F2L1NN
         7R2CDlzY77pUQeUg4bpMM8qktET3C5Sg98+ku0RqFjpVUi02GgHPukKqTSx9TXV7eFXc
         roTtLQsyjps7gLs6VcJbaSuvlPIsgoQRUF6TAy5bhLZyoCxgFAc+udOKw5AkN7D08GJ9
         LEOugAoW/7mFtbWhQMTBJHLKRed163babMFHrhF50ebooNWLBC+SlHwZSTyzS794ljpi
         obeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796922044; x=1797526844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        b=mohEFPpa6lTQ+c+IIU+uP3gHkeV4VlmkyLh6SbX8NWvN9IXLxHfxGdDWLxWahzHspQ
         1O/j4MVPxLd3TK0V+xLTptsB4QlTgP9sUDFkzjkx7EkzGZI4CCR2ENNeUpfH+mQxPjn7
         kIu/Oi7H68CIE1w6CB6z8ZfBxnxeKYeaKodqBuPcBBiz4wcXA6bugBNPwJZDAuILpNp9
         fuLhCcxyS/NyK+TwFg0l7IqsRdah+g8b/Nv8ylmxwdXd0/YPFk75O2u/StyyYZDPFezo
         uvGdDCX5h+OQk6pEUAWvDGQN+9d9z7TCfB8A46AJD00qonTHXqKGWeMBB41nYVm1dxbE
         VERA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922044; x=1797526844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        b=2TLF/xL6v6yTkjqNer0gi/ns7btYg5GXOWWpSO/v5FwMdOKCi2RcI312T9KGFk5IJ0
         pwJ9VZqtEB0mDV/kZQH+VKF4t8DfqzmlAwCxrRIIFSg8ADWETg7ELAFvxHlcaZqfLAk+
         qkgOnXbZZJqRGot+V/NKDd5oYc4mE0MvtgdJbE6GuK158TrXd93Pt1FOV8J5Pw1rl8uB
         K96/GW+mgGjdeqqPeqCF0jOYqQDJSPunjbXHMJTH7yylDWj2tz/wLScAYga5b/iUw+VH
         hmU+c9XZlxt677xc/w5GPok2A0owQ1nCURVeTgUzaabus7cJ9R5Hc87iQoqDjEHjf5Po
         IQFg==
X-Forwarded-Encrypted: i=1; AL+hErEAbs7k5WF8xuOFLZ1BoN7DB+3aaEYq2ZI6IZuNmkqLk1+Nd8buYFFp/WHA1UQq1x8Qeeg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LMWjXuBA2y5ZEzazWABzh2kxS/8bsOkcrUWGlFgdGGkY/7/g9
	CxequEdunxSj0CgUFdMqyakaCG8adPD6676pI7vweyBkCIj11aheyOdCsncH0DjcJxTZH23ZJ9H
	liyiZpFpCRCVrgI7q39ep0Tdimdz7hFMto9Is91Ja
X-Gm-Gg: AZFdTZdoFZDRszVebCamSkh4BPMghdBJJvgJ7mxxE9yF/8iKeA2/aK/j9odfg4ZFYq4
	pth8fVJ1vVf9WZdRxf/QbvCHJxyWc6XNkUV80zxZjLFRhWDtMqN602VolvgCBAbyc5/bk8pghNX
	5fSgviREimL+FVid0g9J4SOznI0EhQZ5exImHT1xK9ihv5OYv1SmoflnNb4cCPh/gkEijYcnD+g
	jCav776Zb29F4k2fJKs52m2kNGqo5lL8JpTRTcYcZGmYEws4e+ecsiv4OHsZn/J7JLT/hgYaNAL
	mgQEUBPw1dETSdIFPfhnGUPjnuJ0dgdd77ozIy/vFUOz3q21rERNOWGbcVfCb6Lsw1kGLVOfGV7
	82obSwJVBiYzxzOCZChtu4AGf/ooZNM0Tpv+LY911zC9jWmotux5CDQ2cwHyO6jPgh/2d61r2tX
	jDND9aRh8hYQsDXkq+AHL3fT2Tj0GhsMEvqtI8wPUGfBTwpKrXfUaKmEi3Il52gGbD013AVL0de
	dzxQLVVgOtxHJiwuePtqMu72OpP0z5XrQ==
X-Received: by 2002:a17:907:8511:b0:c55:71c1:4ce3 with SMTP id
 a640c23a62f3a-c55960f3f50mr480694666b.3.1796922043580; Thu, 10 Dec 2026
 09:00:43 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
In-Reply-To: <20261210100636.08ecfdc4@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 12:00:06 -0500
X-Gm-Features: Aa3M54pRkx-UmyKZIT17Za5989crNGevXwPO9_kKesc2zfqOxd69a7ulNPWyiPk
Message-ID: <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:06=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:27 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > Accessing user memory from a task that has no mm is always a bug. This
> > can happen from a kernel thread that is not using kthread_use_mm(), or
> > from a task that has already gone through exit_mm() (e.g. when the last
> > reference to a file is dropped from task_work at exit). KVM has had
> > bugs of exactly this kind, and other drivers may have them too.
> >
> > Such an access does not reliably fail. The user portion of the address
> > space belongs to whatever mm happens to be lazily loaded, if any. If
> > the access faults, the fault handler refuses to handle it and the copy
> > fails, but if the page is already mapped, the copy silently reads or
> > writes another task's memory.
> >
> > Add uaccess_without_mm(), which warns and returns true when current->mm
> > is NULL, and uaccess_should_fail(), which combines it with the existing
> > should_fail_usercopy() fault injection check. Use uaccess_should_fail()
> > in place of every should_fail_usercopy() call in the user copy helpers.
> > The copy is then refused as if it had failed, so no access to user
> > memory takes place.
> >
> > This covers copy_{to,from}_user() on all architectures, including with
> > masked user access, the user-backed iov_iter copies and
> > strncpy_from_user(). It also covers the unchecked
> > __copy_{to,from}_user() and __copy_to_user_inatomic(), which rely on an
> > access_ok() done beforehand, possibly from a different context: e.g.
> > KVM checks a guest's memory slots when they are set up, and then
> > accesses them from whichever task happens to run the vCPU, or to tear
> > down the VM.
>
> These look like hot paths that really don't want all the extra memory
> accesses and conditionals.
> Remember should_fail_usercopy() is almost always compiled out so
> can be ignored.
>
> I'm sure you can do static analysis to locate all the places where
> copies can be done that aren't always in the context of expected
> user process.

Let me respond to the static analysis point first, as that's the crux
of this series.

The KVM bug we hit in production (nested_flush_cached_shadow_vmcs12()
-> kvm_write_guest_cached() -> __copy_to_user()) was not trivial to
reason about *at all*. Several of us were staring directly at that
copy knowing it had to be the culprit, yet we still couldn't see how
it was corrupting another process's memory. It has many direct and
indirect callers, and tracing which paths can be reached from a file
->release() / exit_task_work() (or from io_uring cancellation,
workqueues, BPF callbacks, etc.) is hard for both humans and static
analyzers[1].

And new bugs can always show up later. The consequences of getting
this wrong are severe; user memory corruption is never acceptable. So
leaving it up to static analysis to get it right is insufficient.

If we could make "runnable without an mm" compile-time enforceable,
then I could get behind the static analysis argument. might_sleep() is
a useful preexisting analogue. If might_sleep() could be made
compile-time-enforceable, then we could make the current->mm check
compile-time-enforceable too.

Now to address the performance concern:

`current` is really hot (and is declared so, e.g.
DECLARE_PER_CPU_CACHE_HOT() on x86). It's pretty much guaranteed to be
in the L1 cache (or somewhere really fast to access, like arm64's
SP_EL0 system register) if it's not in the register file already.

`current->mm` is *usually* hot, but it could be evicted from L1, like
if we run user code for a long time without taking faults, context
switching, or calling syscalls that do uaccess. If current->mm has
been evicted, we're going to be pulling in lots of other cold cache
lines anyway when running a syscall that does uaccess.

And the `if (current->mm)` conditional will be predicted correctly
essentially 100% of the time. I'm really not concerned about that
extra conditional branch.

The microbenchmark results in the cover letter show no meaningful
performance regression, and that was with v2, where the check was in
access_ok()! I'm happy to try more microbenchmarks, but the results I
have in the cover letter give me confidence that this new check,
especially where it lives now, will not meaningfully regress
performance.

Thanks for the feedback, David. I'm curious if this argument has made
you feel more comfortable with the series.

James

[1] I'm not really an expert in what static analyzers can do in 2026,
but the call graphs can get very deep. KVM is full of indirect calls
too.
