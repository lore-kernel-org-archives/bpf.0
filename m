Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418470;
	b=PERyU7Th0TwEXwlklVzuGCnp+3KE4lwxCzGtkkzbXP4QhePV52Y2/FegKB0bKXJvQGRg
	 ePvWfMJwzdiTW5ApVFkQg/r5W+2K/NKyeoa813bRkEEnG7iMbGovFq0UQkZQpAC1UrW3S
	 jDbFuHPDwwoaYSMbIuImQGc4o1lJKchbit5xK4EplTreqQ8TWpFwPMAk9VTK4d+X9YkdF
	 uSQwbrWsdAdpf46VRcP4M1F+sGECNNrLSvTZ5tnf+HBzgcvVhPqkheWPWgNTpfrN5ZAJl
	 qj6rZbEwVdFJDK5IQGdiZjWZ6SFeyCURcgU+zvQP9lW2ZQvlWXcqJwimGgoja/ZQjhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
	b=a6LFJF82H0mPC90jQbVxNW9ywaFteVHXi9QiFRT3Qd8D7B51kDAmU24UfsBM4PY3VG/w
	 qZeBdd41CypHwKN//LPVI9scBqRRRTdblK2I2/wp3qS3uDqtXQSEX3A28LjKLAoU6DpQR
	 T+NCRnZccunY8p/NccGfqmMWSrojs67nZ3V/3fnXc0po50B8wBRl5SyC+0KXQ15I2E86M
	 Di8jRWTnsRrPVQa7CXCjmQRQKYjHKDGLOaMftVitpgDL2wenFHAj1NOOiTOMDPpv4/dwI
	 faEqEgzs4jsi2SWlLZ1fcu627rtgV9CVIpx+a7LxTI56BsWVVQCbryOt+jhoKoYCecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEXmuT1Q;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D35606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 21:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D35606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEXmuT1Q
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1010762a91.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 13:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418469; x=1797023269; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
        b=xEXmuT1QeHNV0c1HoxCUi40OLX9ubquKtA98/AlHp+5eQjkeqB29D40aLsu+x6wyYD
         kfnNPrvHDJPxgQ+Eg3wiQOzRl7qWtT5+yPJAKDsQPGl9h8BxemhBOw9iqcrArVF3P5tF
         VtBJ+UyMbOUREOtWKN39NoZPAmvbuFQ/2by/mq46oA+Ftrb3zDKpQ12aiMj8qNp6numo
         jstBSELDWUSwjtzaKiVIb8lHfsYogdK6vPy1gp2TWE38s4k+9qwLWuxjvDslBtJ7Dry6
         QT30rojwhkmHfhUTmtXSjYxLGHh1pdXEvgramquX2VJhBEwuOILytoiOZAbBg8mRCwKG
         EVMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418469; x=1797023269;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
        b=S2BR4QD+iPserbvln5OKv4injrAz7OLerYvBVz0VwOlTX33T2KQ65/rKLi/ymRhk+j
         9dBjWRSeXuZRmOlkxjtqB76tds5idCyVyK3gsTk1yM3rtnrwBWEq1ZiKhA9OKYzHL3WH
         gsbb+3BXocrx5nuLsoPqvDpAHtLrvwWBip4WyOVZpyUHNoNq1JoBzpy2Fn1giqhkuODD
         j4duwttyCKUMmlcfja+4RbbOdcDDgxjMb5ULxsrFPTKgynD2lFfHOBQWNMXwFVTtdBgJ
         OpB+HmDWoK6Iw1QP/KGKIaJCjFF12BJk5yUQTJ4CEy5jZwIslUcfWvqmuumcy0d3g9Du
         9rwg==
X-Forwarded-Encrypted: i=1; AL+hErEIl2I9OoopEegrXQRwfhC+SDdO+itX4dtDhSsluVxt+IJ7Y6j/b2c2ADkuNdRYo4onfqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp0TtM5Mk8/07Db2WChftyIwwgU5EuHPdQ80ca3k/kCSOvJ46H
	0hmIHCy4PfDpLNpq51FyVs21NZFMbVq/mZat7SfpRUZLe95iWp1o5cAc
X-Gm-Gg: AZFdTZfdDgSNNCi4NnD0i0BP63OPc4N0ou4tdco57zB5V9NK0wLLbUDQhOid0Qn9SAz
	huYqsgo1UOfYhr2/OZV1hS1zleKt/LqjyareeymWqczkxBQjpmzsJ9W6ddaUU3TOdA0imL4xTc3
	KbtLum48OGTPqx1aAKl33ByhLPkJ17lmAaP3Y9/ISIqbWdnQboGjv2A5LN2YSsVdZBII/HVIi/C
	uA+WORgmUm8xT7HBd5/gQUpbLMz9Q3Q/l+FBfRrlYNEPqqVDYDnoCQLyuDNJkIExSWEZ5tRSfvr
	1jvWHE1reALpxmRClYCy0Sq4Dv0EIJNXsxmAUR/QK4xshemkD26KpCGC+HecumcAs2dXUt0HN/6
	YIDQqS5o/odgUukhNhrECRI5cQ50C2l7kZmeS6lChkj0YiD81ijALkv7A2CcpawhySe/Puf5Zht
	tzYHRBV1CyUnufU+rA0FWaRHnTQs9MbmEfSwke5R6HLJtStq3UokT0Jg+uwZpZevo99JOdVFyHp
	JuVRnkja157lkVcoIzhFT/DLcsQeL2oDc0S6fw8W9RC901S1ZF3D2zVH8mVOPUDXNbSJ45p1KuG
	yTc2sqEsQNcQqzEOsaISncwomEABhDVe44StV69Qa4nOS4LM5XPXUkpiNlFzH/j4urt9YpCz9lt
	dzfmOxrQ0VgjSxrSpfURvHLXVG6p6jGF2bss=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1aec:3a43 with SMTP id 98e67ed59e1d1-3b5e06628e7mr2672453a91.25.1796418469228;
        Fri, 04 Dec 2026 13:07:49 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm2267834b3a.48.2026.12.04.13.07.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:07:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 21:07:48 +0000
Message-Id: <DNC977G2R8GY.14RSSH4WFQYS6@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <chris@chrisdown.name>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <acme@kernel.org>, <yonghong.song@linux.dev>,
 <eddyz87@gmail.com>, <martin.lau@linux.dev>, <nathan@kernel.org>,
 <ndesaulniers@google.com>, <morbo@google.com>, <justinstitt@google.com>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>
In-Reply-To: <c9a5f5ba-fa01-4dbb-a60c-f93abc5da909@linux.dev>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org> <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com> <71419c88-4411-4962-946e-d01968e44cfe@linux.dev> <DNAPMU4HJ0JT.2GRZYJ1G9KU29@gmail.com> <c9a5f5ba-fa01-4dbb-a60c-f93abc5da909@linux.dev>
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

On Thu, Dec 03, 2026 at 04:00 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
> The verifier would not use them anyway. It finds a per-cpu variable
> through the .data..percpu DATASEC, not through a tag, and it reads the
> percpu tag only on attach function arguments and struct members.
>
> They come from typecasts: the accessor macros cast to the type of &var
> in __verify_pcpu_ptr():
>
>      const void __percpu *__vpp_verify = (typeof((ptr) + 0))NULL;

I see.
Pls explain that bit in commit log.

> So it would have to wrap each per-cpu declaration of a struct or union
> type, about 650 of them, at which point we might as well do
> -Wno-attributes for the whole kernel.

fair. No pragmas then.

Pls respin as [PATCH bpf-next v3] and cc build folks.

pw-bot: cr
