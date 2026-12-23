Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986441;
	b=Szmk4H7WJ7MjzOHo1pHOo3rtYriEsWMJTKFkH9nLrpkeFExphbLoy4BQNuFz0lHa1v8B
	 sQTcpR2e5WPj9uo5CRa6Efq5W/B4fNN0f9/g/RKEQTtwNy4SVy6Bg+/kZVVSIDjJBxc/i
	 q5XcPpwfer38q7vyXjBA3PlEGZfBJf3ttywdX5imXXIQkERPPbsXmDknnQqgFcJlQUfbc
	 gBo4xl9bIpP50bO19nhO+LZhluYQz3aA9ut/QxfIMbvi/VBWCzC9Lv2FfwBaOeRTxBQu3
	 gENvck369svA+Np71X6Jbxd8i7HF1mUHQyuamd7OM4m1bnEO827iiwbDMNexleUcIRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=089edMGNnGiJPVAFK/FOLbzvMH27Z27lrLp+oS/VPEU=;
	b=AyHvGyH7fcqOAOZ1wJTAbYHTRTTyY6tAYzGJOC1sE9evUTjigc9T8B1sjyyOdX8bTcTC
	 PeaCKNrndG91BirRSj56AK4Xy7L6rV/mnqM4YpW6EOLSaXvHTuHWnIY+Igw0ENZ4d1TI2
	 amE69MfECD936+rV6921XlacNNb0BhXhvZznMO7JwRzBhXpf5v9jpEN/aihxag6/rP2L+
	 7ldvtlogb30XToFAWBz2yEQQ19DJRGs5f9kVf7KgAhzmvnzSW4lRQeaVTDhWQHMzCJxuh
	 giUPdr8iE6OVEfoA6dD2IG+ElziVFHugaWTzW8rmI1ghCMR7hqKW2WINtTgcgH5sm/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLOcEzOP;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5129F606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 00:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5129F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLOcEzOP
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so586371241.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 16:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986440; x=1798591240; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=089edMGNnGiJPVAFK/FOLbzvMH27Z27lrLp+oS/VPEU=;
        b=jLOcEzOPi+l8nLOYgFrK4vcKvTh1wyxoTZlVgYHnaovvsR4kpIJB9KBqvwIDtIURdw
         BJipAOAGGBMDyqAwUDFOmTFEAI9OCqFZTA9nJBWpB3Yo1JdF0we76pu+spXDa9xrf/Sw
         oqVCnv0RduGCVeTsxBACweJiBQv117FqEY+qxC2tFGOfSwUxSRp+QRWN2JnzEbdrXiYA
         7boV91gcnk65WfKg8upM51rZ0MeqhEWswY80gn1S1eU7rZ4ZhIyRRRtiV0QLKjqug4NC
         7CwNouq+DBM7nnWF2DBX4JDMhV5Kdno80Xx8b8n1i7Qq0exT4PApnd37BJqcTbDbvOFd
         MA2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986440; x=1798591240;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=089edMGNnGiJPVAFK/FOLbzvMH27Z27lrLp+oS/VPEU=;
        b=FYcNExaJhcVTRz50VOzhd1HIa6dsP4DD0bsh9WZH0efgpOXc1X/RqKPUtWFlFo3MlA
         QLTJtmpIhMwAXWEQlPYTym3W9hg3u+WRqoOpri26bIKuH1sMHgA9AYeOR+dPbUd7GkoL
         QQvdnpiMNXTqKNKK4huMPB3CH+L0iFW7imHCRuraUErhTtaCz1hSLcXjVJ/JYf39oECD
         J6r6a/JkGEScoT8Ns7Q2fyALEw7oXCAmDwiUmjW7gcKsXnMCZjy4UesU67wJPAW37OnK
         P0rnThDgkGMDHbGQzhmIUYnilXIvi5cKIDWXV/JCllSdRsBbHVcq8RbLDxNGZozMY/uc
         wn1w==
X-Forwarded-Encrypted: i=1; AL+hErGk0J9h3ATK3pafzoTLlfFn09Yhqfp6wc00aNgbjVThyfdgx9LfMsUjtylCzwEkJYVw1eQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3gc/xqseTgBfzcnYEUiySpw/R9h1CKIrsnqzE1uA0wZ+LKgAC
	Clx0moxzeTxBNcaPjcsIf7CazQt1xXxJj2SrXYzWvTYXowU1Ef1G1GJl
X-Gm-Gg: AZFdTZdtmXdX5gLv9d1IFL3k16Rak6dzw1q5k70cXVTcj0Emd8XsDLjeNksfm8fZTuk
	P7qjXimd0rOlZ01+h2LYcPvMSER01BEf+MNCSsHNvhB50VzaDd835CVeJoK6/gAlTjpdhK5WS+n
	oaXjmLvXL4NhFGZTF6cFwId1BHRjcVBQjEkmUXmefehDqebor5afJuyHjg1hhANvAeJzg3OdgGN
	hCjn+0t17qUwSM9sgkIUm7GO6gqMzRqQ5Fvt4Sup5x3EldD8RweCiOxLDyCf3lAp3/p1xDSTz0z
	oFLG9gKp6QE8Hij9evSfC5oUgliMdbbhvR1bfwImwDTLpYxuST/20Ch5/ALH6qPMtXv8I3L5RUg
	K5TpTQLKUwzw2vuy7SvcvePbgGz5QXUB28UgPum4dm8bKFEHRHvxZwSMwD32La6PyB2EY3YwWJi
	0ADWdxV21aTtG6LgFZcMWxew50JRNTfJ0ULuGpFWPXTxWj4qUsMFcSBrsQCv5HDx1hCQA3In7wA
	NPfz3EjYDx2sYf+nEBxp9jO/CEi7/BSH1MZ+yFPH2uJ85K98lM5iRGM4RNXBhI8FoPEU5HfZs24
	Q4tpmqVTidCQhuviN5OtAGQ2w/b7p7Z/PgQX2BzWBicX6SsS3IN4umLMo2jkPo7g0RBQzV7t2Eu
	fLSvE3e5jd0nCPoTtbSKx8ZiB/QKPtIGPMWIL4GkYJEpfPbQrj5zMQi2Xz1krpORxKxZdnvRozQ
	==
X-Received: by 2002:a05:6102:f8b:b0:7d2:c786:5a98 with SMTP id ada2fe7eead31-7ddbffd91eemr1560066137.8.1797986440175;
        Tue, 22 Dec 2026 16:40:40 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35922cfb5sm3147884241.4.2026.12.22.16.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:40:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:40:36 -0800
Message-Id: <DNROZXXLUD8H.2CEL9VIWKUN2J@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <john.fastabend@gmail.com>, <sdf@fomichev.me>,
 <shuah@kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/2] bpf: Keep spilled scalars over a stack
 write at a variable offset
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Swarn Priya" <priya13swarn@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261222230743.19188-1-priya13swarn@gmail.com>
References: <20261222230743.19188-1-priya13swarn@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 22, 2026 at 03:07 PM Swarn Priya <priya13swarn@gmail.com> wrote:
>   volatile u64 v[4] = {};
>   if (x >= 64)
>           return 0;
>   v[y & 3] = x;
>   return table[v[0]];       /* table has 64 entries */

The example is contrived. It's not worth 170 lines in the verifier.
Change one line and the series still rejects it:

  volatile u32 v[4] = {};       4-byte store
  v[y & 3] = 5;                 BPF_ST with -mcpu=v4
  return table[v[y & 3]];       read at a variable offset

All of them load today with a mask on the index:

  return table[v[0] & 63];      r1 = *(u64 *)(r10 - 32)
                                r1 &= 63

llvm keeps that mask, even without volatile.

> syzkaller-based generator of BPF programs. It is the write counterpart
> of patch 5 of "bpf: Ranges from callbacks, ctx fields, rodata and the
> stack" (a read at a variable offset); the two do not depend on each
> other.

Patch 5 also handles u64 arrays only. The same mask works there.

> - veristat on the 239,104 programs of bpf-corpus (clang-20 objects):
>   233,325 load with and without the series; no program changes in
>   verdict, instructions or states.

So none of these progs needs it.
I see one change in 389587 progs, and it's a selftest:

  prog              insns               states
  ----------------  ------------------  ----------------
  ring_above_spill  1029 -> 1008 (-2%)  530 -> 515 (-3%)

Focus on the cases that real progs hit.

pw-bot: cr
