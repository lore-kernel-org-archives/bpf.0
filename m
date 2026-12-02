Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796171520;
	b=auAkwuMQTufL1D+QmFzC9zpVYtl/nZltnxQQXbRxzmGZ1bOetStbpRXSXGKo+cWA419q
	 0kvEb/SkxV+M690Q1/H0ln329UEW+xUk4E+48LsieJF6Bxe1JyRKugGzUuugi+PgEKk/g
	 VoNYmPJeylTuEZZcJ4F9587tuyyMR0trd4Aq+Nte4fNUshAM2rzSiXmCF15pHsc88pCkE
	 cNsn6sdf6OhFY3qSdn0gGtjEMO4mlkwHAoCkwYMWhz+Gj+1Vy1uOLwGYew6t8QCXZTGoz
	 eCoNCeEA2n6Goipun63NlrSakUm+xtO2/lYoFMyeHXQaeYrr9LXpNMHTmBpbgZa9oiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
	b=O58KmxPHxmw2t25vPPPhJcwmleuO7SyTajKhrO+qiY4GcJsl5hmnamd1MZTIexSehaow
	 lifpGwyKCmnYO7SB8at7+RT2Z2gTK8BgGgAVUAaG9ECWAY/2THjv/kpxXApHKp+StN4tI
	 OC0FfkvHcq3TIP0uQoSVeyzZZpRFtUOLwnHE2wGEO69gzlvQVv+FFJpneoCT+HLcDppnG
	 6R97cVXf1u18PN8xkp7pKtP+x9b1B5AG4bVeJv42uAUAyqBsGrgcYSXWkxe9HIxtk5l6l
	 2CFONnpmoFueBw+FtPBc5yB96Et9Im4wJ45428tcRjY2R8t5xpFZy1WJcQ4zMi11nOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0Xx7vno;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0527F606A320
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0527F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0Xx7vno
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c51a14bd405so945726666b.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:31:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796171518; cv=none;
        d=google.com; s=arc-20260327;
        b=rNoamsMYZOixzjzyH4h95UaslzbUrdHCz3PNDz9C71YajBRY7el26UPQluCY4zxvj2
         YCzoifi8SVbWBxmsjom4DWfGZsUbWxcXtv1Fr0KuB4Ogd4xoq9l/aNDlQ4i1ZPIsRfNw
         dbAXgU7dAPjsWU+NZ9uCs36TDxq2DdthyEFGK8Z0ACFnCGCwzk3iHR719WuNCsy4jErv
         nDyT2imp4Rne0YRraVaHiWwZ11NqI8qo2havt1s0A/N6tNkrR1lGC+U+ng5iw+Mz4xCG
         2Kw4/Jyz+qidg3xvOnGobEptahHlLxnVGy9kVzLozYjmg2C68xVrRzdd+SfFElHkzSX2
         uWHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
        fh=7oD5Q4OvqIf07RV1t/JfnEofwSn+e2zX0+y6pJ4VspM=;
        b=rno/pv5FhRSQAA/E8O4ENuWVnzK362cQjelHSdJp8hQNToBcZoK+kmbb+Rk+XasLW9
         tU8wUPzitNZ58GdmYfdVixW8juP0cH4SRX2xdtZxl1r23KPoHQWFd8efeCe3ij4cXsHl
         OGBKKBOhx8lXYowN2UYqTzyCetSBV0NORO8jnsz3b3kNf7TL3h3HbP0JsLQqGkpK9w2W
         LM0/hEKUaP9tIsFOsJ31K9lv4vhAomveCikYr0dADdMePFHdUl8V5gp5CT4bRK4S+U/1
         rLBlhNR6bNZKLHJOCf/p7+xNFhbloVy7PQwUo0GOM62Dx5gTxeqiWhyBq+7WvLw9bxx/
         uBdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171518; x=1796776318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
        b=X0Xx7vnoDJkcOHB/MEzs7rNRv74lyYYtzwmePs4xVIHV8zbjcXEkxviQCI2fKkhlkD
         V3F9DNG75Zoe3m3DeL/cp/VfNMpuwoiuYXk6lngA7pfJCiFDYGFh16/aeB4RKEW2ZpD8
         kITHZBQHqwfMOiAAflTbrdAKSLAWpQaTYeGFRyrn53kz9FFC/DsgZcOQAsM9pF3POhF+
         6tcktALqeC/MsyyaF6IJhwIuZoRBgI9fcIFRy39Tepqa4V6kBD8Ja72dvYk3wKfz08o/
         wV0vUvj5tAaTwCCXSTSfaSyfmvkbs8ACLGMCf+FDHQG2j1Y3WZCbnDZb/a4t0LrQgMjh
         2Tag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171518; x=1796776318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
        b=13JaAS55E7VvTfAJNeB8J1ZdjLIHGnT43kQUl+wvEerHj2viwK4czmasQDno2wARxZ
         5eY/HXVKJV6/i9JTzmfqxNo65waGOrv6S9yF4IXFeVbtTEr7xdcuj0Do6+dvpgZP30jM
         7Jp9MXDz3LVdlFh251PWuovcIe66Rf+29/U9hGG0nG0XCrkTnM6+j5LYiJCTu651r74E
         jx6tRAtTtQsrnCe2Ve2Tuikvyb6uzNX9h37qipk3opfrj0+d+jlYtiOe0uvRpGl2kX3d
         htVU6TQ/42qaZBk41FSIDBr9fBV9TjF9l6yGp+AO1TdkZ9JiORodRgxRMadeA4hFg00t
         nflA==
X-Gm-Message-State: APuU4Z+qNKsYgg8jrnG/OYWr2Nu7Oi9q5QZnluKYRzO5UwrRVPpHPbBa
	Yvm3DQW+oXwFSroDPYOL/H6w4ub+znCbbK/H7/npvexCVfH2TGN82XmMiItHpm9nx/0XaJSKNs3
	dkbOHT5NZW/9cYMHc8mTGXZvmi0GXh0m4rdUKkhfI
X-Gm-Gg: AZFdTZdN4g/nRC5Sqz7rVL7jl6RGViwZyEZh9El8IoAHrp5Zif8TwvUUnVKBoAXrshF
	0bS4DsResYZzzhszFhcORyaciylTWzsWhfRrHryrveAUwq2MWNLrrCh7a5+w1vGIj/SxRtXvuZ0
	u4E8uxsJjQ1ok25+OHHVt7l7Y0soOTHcAixtPQ4ReicyY8DJX7nJfWszWZ87m1p2NxJtLt6ruPb
	3mZ6gCeYrdT1Ad/V50pa/cB0Z8XIOSPq8f2bvB/6hFGiFMtDxn/9UY2jshbmzuAloCLw1BdugaI
	J8niHyVMd9dZ5gije6Z2aiMgzzjkUM5lqxHEDb49Q6vT/n23R9DFrEID3meZAcJc3PWQAIUy91T
	7HpXaBiZF+yWjmEHen8mZ9F1S4BFMUVhuPWitpu0JPw9YzKm0ASqbHkGaIygW/FNlHiKB5O4=
X-Received: by 2002:a17:906:dc91:b0:c40:231:6ea1 with SMTP id
 a640c23a62f3a-c513ac48cd7mr2968169966b.43.1796171517998; Tue, 01 Dec 2026
 16:31:57 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <20261202001344.2721429-20-wusamuel@google.com> <sashiko-outbox-244500@kernel.org>
In-Reply-To: <sashiko-outbox-244500@kernel.org>
From: Samuel Wu <wusamuel@google.com>
Date: Tue, 1 Dec 2026 16:31:45 -0800
X-Gm-Features: Aa3M54q6o1KFyBGdor4DpMeglHk1Z9MMrpjSjx8aJxsAQfQnnje9Vrt0MZLCqO4
Message-ID: <CAG2Kctro7fSAdtHwp23iEZ4EyVJMcmyj38g=iP2vgxgBwKobKg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 08/10] selftests/proc: Add KALLSYMS_QUERY_*
 ioctl tests
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	Petr Pavlu <petr.pavlu@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:25=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> [Severity: Low]
> Could this test use kselftest_harness.h (FIXTURE() / TEST_F() with
> ASSERT_*() and EXPECT_*()) or report results through the kselftest.h
> wrappers (ksft_print_header(), ksft_set_plan(), ksft_test_result_*(),
> and ksft_finished()) instead of running sequential raw assert() checks
> in main() and exiting with a bare return 0?  As written, passing runs
> emit no KTAP header, test plan, or result lines, and failures abort with
> SIGABRT instead of reporting a kselftest failure.

Intentionally used assert() and return 0 to match the existing tests
in tools/testing/selftests/proc/. But not a strong preference, I can
update if others have different thoughts.
