Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918150;
	b=47FkkALkOiaRXMKXgp+WbBX8RahCiVdEVjYv/XSIc6zZS2JrbbZR2/oG/5X+0ANuBHiB
	 RqTbXS2n4kA7i2OlewxE+VRep8r6tfz4i8CnM5JXLhVqZ5F+VSflirgAgMhjc7uxsnD5L
	 SFVWNVgM5/S8ob5UfhuhMQ2HGuUnd7LbGZ1pyKaFrp8oZk974eXRAoYrIICZ8ACYPgb3o
	 jYfgbB1KVoHQbAeZuaFp5J9G1dsRp8W0q+1wbNqXMTiyEQeWyknuKuWy/WoLOgwXydcAg
	 KU/1strt2qOJJfxi9EyAyy/yqvnSvJzLxiGy6mzzBTRdm3HGPWow8MrVibqtmkci5gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
	b=ME86G29gny+ruSMF6aaBv+S5ybobkI04SvXuzDyPlPUuU4lVczpdZRvYlV/1SjbBBBbb
	 scmU4v5iqK8sKi+X/iu5sTloFcBMcZEhqPY+0TYeEHQx1d96YKCqth+aMz0NGvYdXyiqa
	 1w/u1PpcDOXrvyrlU0skm+G+9Pe7ZtXAcla4IKHmOv4qOaZ1E27aY/p6yXd6olN2Vh33K
	 VMo5x+fOOE6LjbITXXntQl3+rrAkNkA5LO22EoGXmOH6ekUNdp42cLHNkYrzUiQ299kpd
	 YyzA39GquOQ4HRXOOzqlfLT3UnM/SKx7/Pe/XEPkuL3sWqWlQurq2esq8Q3oRcpXW+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50851606A33C
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50851606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aa3so333298266b.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 07:55:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918149; cv=none;
        d=google.com; s=arc-20260327;
        b=f9bmec+cwzcllJH+0UQhotdXbLJI7l8Pdgcfj2/x6SD/ob0VpLMw81m7lfLB0H9wW8
         Ly7ZWQ7xeAEWWzsRhk65q+EATG+A/sAzussMqpmQJRy/MisQ9tyzsJT26rKzrQfm6fDy
         i+F3CR8UXIIkB+qYwaT/KQTymvsG21eQzvNtOlYrJDxye5j9IJCdRQvyeS+xLb1cUb2p
         IMzuUqtJ4a8XDJIgwoxRGcK6+Nh3DcjVZnWEesJlBbCSGusC5p9dcVp0SbZOgJ4Ylwam
         +ScjihLujpP7oeYtWWwy3va4M2+ybz/EnIj5ojkT/OVrsuhzN3yBrlxqD4ryuBpkwR5F
         ahyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        fh=yUaCpgl3eJPfygbDeThrMitMHHByrr64sZ27njaNCJE=;
        b=U1eB8u/DrXsjMHrrbCb7PG7BTtnySKEZYnhFe/AXlCbwqpVIsPn032rzW70n81MjKF
         NSOX/xaZqtkop1OxfAeV9aW190mp2YYy1STzwoGeqAsE9dHs0Wku/ruYd7y9YgQ4LLdc
         Hq7mLSVvcaiPlslAuFp/F6Qs7UNfWtze7454EMrl8UrPukFpF6Pv2VcWJRaN6EY3+6At
         g976XuRCa/WQ0bQRQSSnpZGKrRqSXTsPuTHBV1IF73k8EGIdeYBwSrAy8CW7gEvlWH2k
         S9PPfqnXcXUxo9ODrnqXmHlpD9qaGuRS4h8DuWX7ApHUKBLTnhBHnPOpN4ACLaSKPC1X
         gTQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918149; x=1797522949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=ari06EuBjftn48efT93JjEuTj+0ggs9/G8BTsKevIg8DSLKw6aE8vjD0ZETaxQkU1K
         0oogiivGXWQ82/g8EsK0t0ZxiIbJBwUUIUzTWjmUGao97viUraFb2VoIa4x+A8WOnyZO
         BhEnGGgTsHu9JksARYOcFHEcPQJchuxsceWy+gtZNMY9XrslrxwlS5qjxqPZ/PCPzRNl
         Hj8Ui/HLwlp/1nHQ2gqAFbN5SwCFtn1DqL0+eutUCpcZ5UMC8yXHjQuXZqbY0g+ZsgXH
         yzszYqqQnK50BoyxE6WaLqFqBJ+mW7JBp6HuO4LanoX8bHXduncf4o6vz4W1W3XKj1GP
         h/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918149; x=1797522949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=mfN1/tWLV01V0fLI1Qi8PajJ1CG3B2AhT+lAMjA/dlkBPcEhewkPiXtKTvE0g8y59S
         2IjXtIXmUxrs2+64ZkAbsKLt5dEDeSSw8P9JpkQI3YnXW3GhAaQfd6/uHxmnl36AjHnL
         bJH40TtG0bhKj9ThVTv7IusGNc5H3FJXx2udFkhK2oNarDbjRgvDKcnVmc3eayXrYmY3
         5EXroQrpl62guMlpKAEZKA4SmNfr8qIObjbKX1dsx3z04A8NhETmKhD2MJotF7JYJkRU
         uZv8wSy4hci0tUgrsVLghrsYOUGhJDp2j9+Ews43h0UzKawTPDh41SY82cl9EBl3xWrE
         JBng==
X-Forwarded-Encrypted: i=1; AL+hErE2R/1R9HAudCqFWbxJ++cUufkM06LvB4IiECXA/0KztwUN67M1/pll7Xl+CPoYiyCQODQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC9BYXAJ7kOKlRbuSmXQvRMlSDqBMz3u5SEcQlWqZcsNMtpGEA
	/wVMNrQgmLEIdm/1HoQEfujATYiUbhppsYoNh1MqswbBNXw/QnJezm1jfyeHOslzcQ/ks1Loebj
	CtgRFMAz+SrC+Cg5u3PYICwclcttjmByMghCWIH3B
X-Gm-Gg: AZFdTZdeM+AUG4Zh30GK9Cge84WrmuKBft4lgpA6VMlT3rOWYhv1p0QGuw4KHEmanJN
	XKwduqi2ulHbyw2kXXCgdzlvMo688srGBP5mFKWTMWO51yVEAxSe0CAYaP9VjoaMuVxkLx+3fUh
	kat0KZztLlJrD64rL6eaZsGrGC7CrBdlOh1iqQkmAdLN4nzDfYhPyKgKI1l6uwurvr7XDt4/ZxK
	k8V04jD6dboGtltJW05HSVoKUKT4SUyILV2Sem08qqQ9l6IDD1HL/SmlWpcyf9+bXUxAYAHJMME
	zI5WLMhDcdrwHKqm5spJcRxqrFxk5OdK3FKBO/Pq0X4bzo6mgXEbIt9gDRhacLdOmaKwwDAHn1R
	9V7++tSRcpo6kelNadZebPiJqglFWN9jfAGdAEvXcgTqwKvqQI5z/bbcvoR9Y/zI95YSb/zthwU
	iT1ZHw6MJC9MBteKUM69VH6dPbwLBORDB7LanEE4Ca7PFE26Cg1gYh01+d+FrpFDgA8J+VmA9U0
	QOPxLDcylqZH5F8RBln0z18G4BZF0nH1Y5+7Ff70gx7JCQ8dCh5ABs=
X-Received: by 2002:a17:906:3e11:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c559647436fmr348550666b.39.1796918147961; Thu, 10 Dec 2026
 07:55:47 -0800 (PST)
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
 <20261209163830.476066-10-jthoughton@google.com> <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261210101100.143fade6@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 10:55:01 -0500
X-Gm-Features: Aa3M54q-4iNP2XkXZGRjHg7-dh8gFNsZnWTufnG39vMD4lLJPSxUc1Iz4nKsUCY
Message-ID: <CADrL8HXiSc-xi1Ni8vE-Ds+=zNtLM0LFy-125qgYW72rT+m_iA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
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

On Thu, Dec 10, 2026 at 5:11=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:29 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > uaccess_without_mm() is inlined into every user copy, including every
> > copy_{to,from}_user() call site on architectures that inline user copie=
s
> > (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> > adds either a __bug_table entry or an inline slowpath call.
> >
> > Keep the NULL current->mm check inline, but move the warning into a
> > single out-of-line, __cold function, uaccess_warn_without_mm().
> >
> > The trade-off is that only the first offending access in the system
> > warns, rather than the first one from each call site. The stack trace
> > still identifies the caller, and the access is refused either way.
>
> This also adds a function call to a code which might otherwise not
> contain one - so reducing the number of registers available.

Yeah good point. I don't think this is an issue. Maybe I spent a
little too long looking into this, but I wanted to be quite
comprehensive... :)

s390 is the only somewhat concerning case, but I think the text size
measurement I already did shows it isn't important. Let me explain.

For architectures that don't define INLINE_COPY_USER:
 - `copy_{to,from}_user()` already calls the out-of-line
`_copy_{to,from}_user()`. Perhaps this could be inlined with LTO, but
my tests with CONFIG_LTO_CLANG_THIN=3Dy revealed no inlining. (Results
below.)
 - `__copy_{to,from}_user{,_inatomic}()` on powerpc/riscv/alpha calls
out-of-line assembly (like the non-s390 INLINE_COPY_USER cases below).
 - `__copy_{to,from}_user{,_inatomic}()` on x86_64 is genuinely a leaf
function right now, so that case regresses, you're right. But there
aren't many callers, and I'm looking into removing these entirely as
well. (Perhaps this line of discussion will come up again in that
series.)

For most architectures that define INLINE_COPY_USER (arm, arm64,
loongarch, mips, sparc), notably excepting s390:
raw_copy_{to,from}_user() calls assembly defined in a different .S
translation unit. AFAIA, the compiler will never inline this, and no
forms of LTO that exist today will inline this.

For s390, raw_copy_{to,from}_user() is in fact inlined, so we could
genuinely be losing registers here.
Some .text size results for s390:
 - Without this series: 21,008,672 B
 - Without this patch: +46,195 B (+0.220%)
 - With this patch: +54,440 B (+0.259%), delta: +8,245 B (+0.039%)

+0.039% extra text doesn't strike me as concerning.

For completeness, here's the __bug_table size:
 - Without this series: 178,480 B
 - Without this patch: +19,152 B (+10.731%)
 - With this patch: +96 B (+0.054%)

And the x86_64 defconfig + KVM, CONFIG_LTO_CLANG_THIN results:

Non-LTO (LLVM=3D1):
 - call/jmp to _copy_from_user: 808
 - call/jmp to _copy_to_user: 660
 - call/jmp to uaccess_warn_without_mm: 54

CONFIG_LTO_CLANG_THIN=3Dy:
 - call/jmp to _copy_from_user: 808 (+0)
 - call/jmp to _copy_to_user: 663 (+3)
 - call/jmp to uaccess_warn_without_mm: 55 (+1)

Thanks for making me look into this!

James
