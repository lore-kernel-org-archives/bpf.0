Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229096;
	b=FOrVSa9tRai0lgkEhV132HZkXc5YFjqW5WdXRUvz4NyjRbBlMxVXTeUjf30jsDYMD8/p
	 KbkKJJVx9vbdFu6SyHK+cagsXG4zlnjq4aG6J2HizIEDtcMvJb//F5UEkV9GyND5EX9s8
	 crnfCNWPZKBR0fzVYzH7kEPKJ8ACoV556WRNGN0vZLF55yskw3MCiKz7N8h9VyIhgh1kD
	 xCz9OVS3ERiIINpFUpkAD3AvL9FIOZqo2ZN1cnTLxphXQ1GgcWNsWtMSi/TQvrqowQoat
	 jAYHxCSdU3CGH2tUIAn6G1mNw2/aq7/FesAR04omsGtwwbTVjES/L/qbMByWWNjbmyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=gA58Ywtp1QJU3wNS1CtdfXLWPXSBYoo4hP3NIGJHXLEo4bL3hFgZ+6Gj8ELbBmtCBAZu
	 Z7FY4QFrt6kgJPeiP/V0Ynsh9C2r7w1x6eqHM4oZF4o5x6jtze2KQIOh678jhbAtN9/Bb
	 VlwQ/jNGmbYiu4gqqk/6FUh5mOIpEEIoemt+zEFteRQRarqMY0gTnadbC0JJYC9sEZhFX
	 LBmEgQcfvY2ggqUfIFhUqg7eekS9IBMlszTTtfZdBl563czacP1oHNbBHFH8Ggyg5L8vg
	 YwqBH6cOT0R2mJ35AkVu4T/bUp43JGdkvDDed2Ev5n33umkDrm/TkdgZWFAoaXOtT1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D33606A32E
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D33606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5126505cb3so1804304866b.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=RAfylSmeNRK/rVrkGvYuOAT0BZYl54zl3TzzU85a3uXzTyW6Z4ryjDY26bDSALuQhj
         sShmiMJDitlGKnJJEKuCe5ulk4M1qLX0QK9t+S3/kkq3vhrs8UyrXmln4tUc4DIsPgMt
         fOxh1IuPpLr8JPVjRjcR98TbmebLIEy7UjyGC5B/CW2MmprPw0yoJHRiOP5iwTdrFZj2
         +5eSLA/u5kMk1UQMYDUhp+q1580jPtW+x0aldFRdS3XzjqF+xPTKZ3fNoOyw0VVDI1z7
         dWSjTnP0gz3pUetTBmzOS4cJLypygZ9kIp9lrrShlAv5Sm0a/yDwZmIts66yiNlT9eB8
         1zkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=NG8baMtriABbQ8ZVURDiHiqJpqnIC5yF3TKeBIRyD/U=;
        b=VAcmhnmfiF8fo5pch8aVC5KQ5q4a/vuUDTLUHl/NXS+0cCXFInP29N92QjiLpV3I9t
         S11cfuuh72Kos+93P5aW83yPbbWXJUPfdIY+7cBAEAjAEnIVZ02rMH+ezCYBwYLqmlEC
         AgHgMAJ+nj3HrX8NAEoLv0mfSxNW+ZBfNXGEU41T/Dggk9FoS4Apk8hlq3Nv6fJ/IUHY
         Kwa1kmLYee2f6oCbAzqHx/AnldxhLyfBSAgQOphDfHpoT3hTXl7aEXvfQJiO12xB7lC3
         i7HOMs+xTKlnRaurS/DIJi/nPiWcKHA99FiRx/rJ4taGJNNl2tv/FZxQmInQJQdVM1Q/
         +5rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=lYb7vWw5K+us0RpAfin6vDglY5oMTp5H6+xkhFh60bUZAePxeeAvZoR6jVLT11hAwn
         funNd8FxtVkrP5arMdQ5ZZxrTBGit42JuXyyrKqZRtruKKDGnvNQTne4GNzn46gSLnQG
         S68JV6Vxvm/bZV3+ZPbqTe4o+axDSiiy4yb14ztAoJG0N7eBwDyTshxoXJZamhWz82xM
         k9XhnSKBIkGEyu61UliCKgmL20+5FZP+gU11UOSUO+g5SIotlYUDf2FcGhJv4xfxSWEL
         8B30Tqt+YnpzgXo4yc3hqjgSLkmZ1mK4ov0lHI6ZNNyAMsJ9qogDJAuGI9CAEPTTC3xU
         prMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=NaYrlqEZPnME2r+4q7+qF5MZv9JMKaJ2Czoiz4kWQzPurkMWYghS6xL7cewfZD5F3H
         8CmzzPpVv4Hnq4Pbk7US5g0X3hXyOwZZDUIMESvbYSXg4ZSHAj7b+qLr+ts+fK+wafh3
         gJWhwfGRoUikJ/pB0Oxe/aCcnOeu9yCEImgtaEpjbrOW+FDVtnS9fNpy+t/pDR6WHbsu
         Ykfcp8Gkn83GmoUO6PoNwlYmFLdSGD3jfsfZOQ6vzX6OrlQ5cR9yEqnFN7+8hwudKcTq
         fsALjd60VLH4CG1U1PHq4+Wyp4M8VhuydHn6Wc65STzZ463HMNE2YtSQUNl6b91ugjIn
         IFpw==
X-Forwarded-Encrypted: i=1; AL+hErHZ7D0Vvl3vZR2GqDts/jCTSuD+x8/Ffx071+7DTS3thjDMFBN53UcTtOZ0DVqEC19Jtls=@vger.kernel.org
X-Gm-Message-State: APuU4Z/f253VOG19gGSGPkH5bnBTS1yRMGcOJ854Yue/SWrRlMwFGfkA
	Xj+ZvmUlmfkWyuVBdAHBtlQb5MLs4v9kOclfFa10B2V3nHxrC5lK2peiad2umxV90yCLz8BZZzD
	5bOb5RrSSBYBOPC9m/Z/sSH0FQskQlrmj9JyKeZRX
X-Gm-Gg: AZFdTZe5UWvfxwIVkYYyp+j5pTPzfd3ZugyV8ATy4KUBa4kB31KUxkKTG761XlPNKhF
	eEdBRHc2VrXpRKzUAickzV3lbfPutt+EmT6fudB5BUHoNP9q27THK6vHdQXwsGkGZyDuSXjEH82
	8sEIXcoLidS3W6xVOWAd77lvj4EuKOiOwXzah1/7UxNrh5dZDQIUtGe4DdQOEgQvLGQHzWnFWwC
	oB97Rk1nsERylrgPMJwMLdMeqYDDefhynPItrk7rh7TXLjAay3rXRxtAznqA9TxZu5rQE7ag2d6
	NaOZ7Zb9+cE252VAD6m9AMj2/ymD7Tx4dhf2kj6ldiZpu9lA85Nkk3EMXyK+JaMUhD4qmYtQUsi
	9OWv0GgMUqLGM88BYuTy4EQQ0mq4v9YPM0YQDdlp56xcgpe//UwcSd6qTZ8vwwwDyNc4baWc1td
	YqKm0EJ867iiI/Xgm25pnnCdIUOFFCj+VQBs0u3K38tcoMlMBJr1/DzkKY+53lSrLv967SzBnQ2
	PY8CrOdX371+P6xjJekihUXQPbfbQ==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/
