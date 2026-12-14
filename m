Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274379;
	b=2UN55J9lD8iT0Jj5etfs+J5I2qEHoIoRY0hHRlYyNUcHLt30wK2jv/G0echSsy8GRm0C
	 UwrurS2dGkK/M7MVIAYwdswreHYV3um/w3KQzohDRYQ3RqhNxnpZOJAs1Wx6yDvNDWrBF
	 98LQN62zOv2rSIRCim6TCTeD4JeTc8BmROXMKOMzcig1I4GctyIjJo6UWMQBYqNgarP1D
	 plIYqdgOT3hFqYsTnQrliJ7V+D99sunrWjzCe/LgIHXqJp5Gj3fbHZQYazsg11CAz5v/6
	 rTMKzYmOrprJxy/2w3TszssenkIbvrg3IMhFl2g4M03kWbpbrmfMOur3BYtN02uX72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
	b=hqbthh6rt3CN79pLeVykC4fHVzhf+4u05CT0bxIbuL1xpKY0B/GyEwB0lKDoGrjW3VAS
	 xVZUCTuoKj4arvAuxaGUwMNHVaLS9Z5NNowpvdTOPOPSUqvtY3812Jnl3Zb2ljLEXAw3b
	 5PvKqgXL3iPSt1J0dWHBqbmrCTO2cUZCGcubjmJjUlCCyTO7o0Ox82KQA79+TDEeWEF0G
	 sH36IPrgVdrlZa6gVWYEXxlppAJWjOhel7RDBDyAQgRNTQb2dNODeEFAJG/TMk4fJm514
	 UuId7oKJqYUfLIdOeqi+K6yHMnnneUkfWhNn9f1AGjli7JQRpE93JrZho1EBo80uCxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OA5RUaTC;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4479606A326
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 18:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4479606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OA5RUaTC
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ae474103so551078066b.3
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797274377; x=1797879177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=OA5RUaTC6+CMmFA1mucdxkqdgvSQCdBginqybFlts4KQzuGvpwLtpJU0chp12famM9
         ti1N5XXNfvnsDrwddilOmB7CXRxUDvn9ZpIK/sQMQu8qj8CJY3OPHbXpm9NUYWb9m/T7
         e+n9NVn8ATV79Uyz8Tdt6GBQo+cz2sqRMxv3c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274377; x=1797879177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=ALvOXVMa9UPliwAG0ITgyl+30UtLfz5kqKCM00CfHBCS1LrIuh/LVdZzDJIX9d0pLR
         mhkkgr0QI2bNt2YSbUH/ZXIqSnL7CT0EHIq8Yvry6gkPGr56ZcQdOD0zY6X4hf8sYhGD
         xlAE/ilE5GBJvYQ4mzZwjIUTpGJOTNa0sFD6fpqqrbVhp0f7zAB730b2Qs6UYQoQ3xS5
         6j+eyhZK22HvhLmZqvNjVpuOS3j0eLqhqCY+m/NDAY5EZSKyvlmgsxh9d98/je+urbsk
         RxI3d2peB6CmzV1ISdKy1+hojBRBlpXAXnNEOLagSwJvpj35HEaUbkzpZ7zKTNYLGrp9
         8wTg==
X-Forwarded-Encrypted: i=1; AL+hErECqLbFuyYX+GlLU2LJZHZzT0KW2zJVfd7DYWjiveU7SHObjXL+uKoikpJ+fnNr+XBnCs8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dHZKdIt5Vl2gjsiTTElHt/+hj4yUU773mzz/F97s/Qb4AjPw6
	HRXDKTFl5OPNHPK+9biY3KbilFdhKbj+LlqR5QpT7/Zq3kNFVlm3XVwB+adK9t7m0fBscb6hsOX
	K5yL+TNQ=
X-Gm-Gg: AZFdTZdkVPC95GeuxUqvRRiKVxhNDI2wjDr4M0To9jpRyb8jxrvCP3d7ABxOXF5Hwsj
	IjIGwXtB6gR+5ESo5pa+UzoFgMPmJhwxEspD8PthY4HMGizdmr5uHPyqZvqJ7vSoiU7+cyRJbvt
	V1K2/XPHMQ1nXsoXH4SY3G4Vf0t5k2L9EuK5l2JkAmv8s2AlsgTF93I3zoKltu2WUBD/HWfPrYG
	4Sa7306wRLku87h/caG5hnww049UcuVEbJV1V4VXm0mlTNdYl7+9cDIvyKNof+/xg5VC0KXFw9J
	Gjssqi5hTQ0mmHzbLLubFGrCZu3cxJOnokKpQKl9R5Dt55cIaYBg/+jX1XRjYOAT10AJQaedRgA
	0VhCpgaEfl0tZax7vHzrQEzPgiIMcO1WEZjhCJWtiOEXq+6Trf8RuyfbUpBsbXsSGjgisf4VfuM
	3vLuzNpqATdxfx1RAz/1Hm7EjYly6w7Glv5p7d4ftnyBybiDE/najz/Jc0k5UeWMY1Nt8NlauW4
	sqhBsR0i2AtwVzMPfXA/SWSjPpSH9goqjF/XfYd8iOSq6fbuNOIURIYyR9uPOcFta1Th8NUv1lq
	xXmtoOIS10Kyxra+YNUoHRWHwoFpVWIif5ts27AhTwIussIds8lc2eqesjhA7/NbQaGfxCYWRO8
	jT3w=
X-Received: by 2002:a17:907:6094:b0:c54:9fc0:dfdc with SMTP id a640c23a62f3a-c55f38263e0mr504694666b.16.1797274377045;
        Mon, 14 Dec 2026 10:52:57 -0800 (PST)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com. [209.85.218.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016813c7sm213652166b.9.2026.12.14.10.52.56
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:52:56 -0800 (PST)
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c52748f6330so528601966b.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:52:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEDHgaGXgZmTlOjelMqzpoufIgoVo28yF7p2umnOHTDBJHEL5HPC3R37er2FZizU6GNXqI=@vger.kernel.org
X-Received: by 2002:a17:907:c490:b0:c51:ab6:1c73 with SMTP id
 a640c23a62f3a-c55f384cea9mr466715266b.23.1797274376076; Mon, 14 Dec 2026
 10:52:56 -0800 (PST)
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
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 10:52:39 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Gm-Features: Aa3M54rod09SwOamxAWp4bzvJZxeybNbDfk6rOZy_4JsSLVgURuXPOSHPsjFtSA
Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 10:39, Christian Brauner <brauner@kernel.org> wrote:
>
> I'm not attached to how we solve this. This was the most obvious
> approach to me but I'm not a lockdep expert. So guidance welcome.

Honestly, I'd prefer something that works on a source code level
rather than with lockdep.

Don't get me wrong - lockdep has been an integral part to getting our
lock ordering working at all, but at the same time the whole "test at
runtime" has always been a source of serious holes in the coverage
because it only gets those common paths that actually get test
coverage.

So it would be really nice to have some *static* checks that don't
depend on particular hardware or configurations.

The whole "lockdep didn't know about X" is just one random example of
that kind of lack of coverage.

I wonder if we could have our automated friend simply build a full map
of "this functions XYZZY calls functions A, B and C while holdsing
locks X, Y and Z", and then just generate a complete lock map across
all architectures (and all drivers).

And then statically see "look, function Q  does a user access, and it
was called from P -> R, and P took lock X which you should *not* be
holding over a user access".

It wouldn't have to cover all locks - you wanted to mark the
particular locks you wanted checked anyway.

Hmm? Wouldn't it be nice to also catch those random ioctl calls that
nobody actually tests because they are special cases that are only
used for some odd thing that isn't run on the test servers?

              Linus
