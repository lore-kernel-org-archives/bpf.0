Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610925;
	b=tT5F/nMlqFis4uQokXZUjo6/mdLDD2B+uyB/fmEzcwBcrEc38WNWwdu+3QlWn6wnz59p
	 HATHy8sz57/8OYLGvN3u9gSUmm0xNJwKAsaoWkjZ0DvvMUGrsV/CpIzfhIjm3aZ5N7iUH
	 9Vn6IZOY+IlfFRa2sWG+/i2MWNLQO5RYXo542o4xtpRwlj7KZiGHqZX2sueWCDe5HwazK
	 q583jc6+M6DRMtGD4BOtoHtg1pq18KZr0anu/jiad/5nSS7sL4NZtIGpzJ6oqH4Hny2Rp
	 h81CgqCLbWxjFWL+6Y9PpRtR4RrjfOA66WTYbjo73rGvRDD0hgMm7EszFHZkUZWRKyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
	b=yPQX4hAshP61vD+W7+HYDT6sLZ0Yz+u+FYCGm9vIxJzZpbAMi2ylYp3lCZ5LIxugrxNj
	 NE1jlbeNlSsWBH5DIUvp5w9Bden1OQUFsEP7RukkGbs+3595LcvBgvQ3vO2kTy0BycU6S
	 c9cBQfzzOIAebca3EXl66oDyk2YECT9G93vMdreMstGIjaeJuQm6OellO8+LGLal95AwM
	 VXXhGFXjVaFvS6yUOEWV7KvsozdCpXWFax7LwmHNLy0uquml3T0XkAcFsqEmsSw/+aEtG
	 wmQbmwZvrBgYOWPtSxSImdgN+CgtZj/CHcMynebV/ZLJO9ojBPng8Wh/fMV8C+iS0zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JL6M+xRz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5381E606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 02:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5381E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JL6M+xRz
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39b3be1feso62444e87.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 18:35:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610923; cv=none;
        d=google.com; s=arc-20260327;
        b=jYSckI09zJdFSidRlVzLxt/aq+WSHmSMaqkFTsRc0b5ws6kO8XK6Jx95VpBo+YZ4n7
         imKeb1gSRH1Ft51ohaRxAHwV+WF3iLq3Xanuvi2dgfN9g0cLOJnKx/MS8nnCvy4ZP4km
         JX6q0jMf8WsRE+s3CQ3SrAIerOtIsPfqFmbjWCWOaScHVDDmLMaxFYR/FElqZzkoqFKG
         IWbcw5oQp26Dc4bbL5WFoVAX/I/OoIDARyR6SsiAeuCNR4763/qmVUzS7LDDispRPsiD
         yEVD/ME9OZCTTz6HwYLA/Ljc7RmJcUiWBcmFkYRDtBsXEHMHCrg3BgIAEmy9wrwoKk51
         LflQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
        fh=PfqykcqaI+HAg4ZWH1K+lWR0ps72DV+3k0g9v9fr2Ho=;
        b=J46BCpsnpPDqCCT4IPkAlCRA2dNeshbqEXFs/EkzFXQP6QD4ky8mfONK/SxfON/gu4
         4aVgZ/Na85AoDh5P0DPxW3l4YO1s8fdCKd62liY+vuA2vQh6dbNyj1+H4mF1dxxeS7v1
         glUcSVAmtwtgWGw/dlnnifbBuak8vQ6K0Z7w+5N3ElSHPi7kQQoqeSr/+cM+apgsXIgm
         7T1XoBGl/4oXgjc84ErtWlbI3o6nvaEi9/mgEo7/T2KXtuwWyIg7GYI+ZWLymKRLeiLT
         JLG9rAE3l1cZ9Ipzl3Jixh+jTdZDlWJr8vDz4G2/uYEgEZI7lZKz6xbyOZR7z4m3kozc
         4koQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610923; x=1797215723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
        b=JL6M+xRzmOGLGfLNPgTe03pPAcjwQpmZF5k5i00Fv5K2CEFlHuBEUndyGgCwWPfkbj
         kOev4ZGtT+QBNyJaWUXRmlDB695aeaASxwsu8GRbkXnoZde4UnYb8uIWfmdqTyUtqEOc
         m9o5aUSWOF/UL5JLjzFVfTj3LbHhunLjK8UJFLkz1KCfX1zoXo64c4MtBPPbWbsjz5wL
         ShVONL+x2S861yIaGUXBY9OPqhhHPKT/BEKvyOMSMCC/LyMlSc8FvxoFx7kcGJTsLWLN
         IEB8kbw6LUN4Zdcw9Aefgdc6brpdTwslScuVM6R2LatLNZ5qJGDRbRqcrDQ764jKmgCo
         HHUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610923; x=1797215723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
        b=YDwEajDYga32d71C+hbtmME47k9pQwmooP3Vq6fF5wOhJrRtXJ6OOg4phZrD6B/HEO
         oFEpgXLjMKqgXwHn820cbNg1FFTRQgLsNd01vOLrNmqr6ANGsClsFRhxtjmeKapTXeog
         cPJYy5ts5thEGuMqnNs7E1/RUgaPbd/Ohwi0WYYwFhvMUJ7G8umpFw+yRK+c/iZkCohq
         wQ4G2ekLr1ceGFHiffR/ALplwpxkWhaccDtbqT/SSYWZvCVcy/JHQ9lg5FXE5OUJk0/A
         0GhiwF279QysuPOjdwN+Gn6bUmD8/BKx9YECohGiNVAwCBgwbKswisfzpcmXkiML7OGO
         RGZQ==
X-Forwarded-Encrypted: i=1; AL+hErE1MyP6g9jAmfba5spSTvKqmDO4qn4vY3KA1Tfw0ZCpsXDhgeWv8KgCaaUdZpYjqbvY6w8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBsp4bqENTL9E+RCouETqZqcDEUoYJyFkohQ8K9mLGLqI93udy
	EUw0h/gei+lLFzF2ygnOIgKKmG5Soy9R1N7py7/Vn+kh2gStF+sJR8jPbTKidkG98I0Cl5EX2fQ
	zvac2U5DUM0tCfW7s3E+0+nSYFzZZx9c=
X-Gm-Gg: AZFdTZcwzjUsGvVQDXqabH3jcXS8vc3F8kC3H1o4X9DDHnANGfsUvRuAMhEauHlm+Sj
	eI9/vru5S0A7Exdd/4mhumPrwXvpwJjqJSwnLiKum3k/udgWaKfIUE4bKSnmngIR09RwPbqF3GW
	3YILDGLIRLPs+WQJsU4Cr3MN4tIRHdVsfGKh4tNTwNVNpzCa+LHaN0xwI1SBsRqgi9WTRZhH1nP
	bGj7YxWMjUYg/1p+y7dQvdRidewJHuBokdUt4WaybOqcwpsm8GX8y3Suaw8EFwTnYsm0ZXm57LK
	kmUzbd+POg3XAMMVi3KXWABDfgdulwkPs26VG6scZ5EOmmdNepFnx3K6qVZXRyfnhNLw8arW2tc
	KbnW526K22zAWUgM9BAcJ0CS9TjXBRYep41Tb2w==
X-Received: by 2002:a05:651c:1403:b0:3b0:2349:7e72 with SMTP id
 38308e7fff4ca-3b023497fd8mr4352561fa.1.1796610923488; Sun, 06 Dec 2026
 18:35:23 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <20261205033951.1811578-3-hanchuanhua802@gmail.com> <sashiko-outbox-251056@kernel.org>
In-Reply-To: <sashiko-outbox-251056@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 7 Dec 2026 10:35:11 +0800
X-Gm-Features: Aa3M54re-Ra7396qWprsJN4DL7j35cg1CQVl_8XHZp5cynubTc4o8NrTUa0frIY
Message-ID: <CAD0eUrbB7P_vNcHrMyjV0B5pNZoE+9AcX-48uq88Oxsw6CKU3A@mail.gmail.com>
Subject: Re: [RFC PATCH 2/2] bpf: use try_lock_next_vma() in the task_vma iterator
To: sashiko-reviews@lists.linux.dev
Cc: Suren Baghdasaryan <surenb@google.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:11=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> [Severity: High]
> Can calling try_lock_next_vma() under rcu_read_lock() run synchronous
> __mmdrop() inside an RCU read-side critical section?

Only without commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
vma_start_read()"), which this series depends on, as the cover letter
says. That commit is in mm-hotfixes-unstable, but not yet in the tree
tested here.

> [Severity: Low]
> Does removing this check introduce a 32-bit wrap-around regression when
> data->next_addr exceeds ULONG_MAX?

Yes. On 32-bit, an addr above ULONG_MAX is truncated, and the new code
returns the VMAs above the truncated address.

--=20
Thanks,
Chuanhua
