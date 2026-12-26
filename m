Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310338;
	b=hftUuj84G7sNRYjgyeDrSSHWDHwnhAqBX10Zzc/Uyu3T5iKoU/Fs+sbigp7xvtBSd2Xu
	 74XJxa6kftLbaj4ERrl3iH6qZe1aaUHIwwzkYk5ScK7S6WdCKdjmhhB0vM9EchmBuJ8tM
	 qilxQjCr5eEgoMgPljUBJKb9SWXQ6JS1jUTGVt8SbRLX2FTTz9KtsKrp7ewtMXvkKrEVH
	 CCKYu45fbuJLQTHB1LPEQNmz/rw2+/7hysaBQh2yjrU+6moE1+1j4/mzNZMOPHCNlum2C
	 XMCX32P+eHA809mmAy0r4QRf+3wU83XKBETYm/5gwdBoAHWYyS5PRj2oM5WnLiEgFMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
	b=QhFLhE7FSe64IBE/t3pgGJr8otXDoKu7sgdKFBYfjFpf/P1b3iBi0cs74/5pFyflBSYu
	 lecXNiYIETpjPa86hBOb9tKnO+mHwBcbbtxrZI0PqMgQrGUrUM39bEQNl9oa6hYuQ4itZ
	 hoaadSI+1TR1zcmD/YoGLs6GI+HOqFptrFgIKixaeT+UdhUEJ88g7N12xg3molIjdjNfQ
	 YCdG5N5L7Ed70GaE+G4zj/t15XhlY76QJemUVZ+2/XPKbbLqbvu5uCmDr/9Vvwgz1VrRC
	 YGdknm2iaqQbtxQNYL57hDFt0b2z1fzPZeGUv7UnjpdA/t4srlIrjYzRCgEttwqe1fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hn/M9F/B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A67606A320
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 18:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A67606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hn/M9F/B
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb723cd09so227105e9.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 10:38:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798310336; cv=none;
        d=google.com; s=arc-20260327;
        b=OKZbN6ivIGQcIBtpSR57cxXh4RABWxkaIuidMMq2xyp8vXUdZhSyKrThx/JGbXpGlN
         uRWCk0aQIKM9VbobY8udHdBYrG4JEWzx7LhHm0HCYVpkIMOocg+0B6kX6xNRO959Oxux
         aTEkCgozdIBIlvtEH3V86Ev1VLWu0kfMuZhgWQuWub8cCikM+8QU+wIvD8jF5dlqqb6Y
         tAZOuUKlFHca+2rtvsVpRXhK+xEuQU2ty7pvPgztsddtSp06+J8FCA4s+/6u8ql8D8LI
         dnm+EDNX9cSBk9IP9WNGzJog0+4GLr+n2FqTgUSzkO8UuR3WxFUmrzV6CYKNZseWE+EJ
         fZvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
        fh=iAgjXNz/u7GkhgssgKXVKuzZ6foFv4Deszc+Mhcoyqw=;
        b=MtR25IV67QHI4bbGaTiywvB5TGAkSeE3tjJL7LE+dhrrHh4efoWheZNaCw7T/swf+3
         t/9Qq5VEUYybmyWy7D95udy8VueD+XQ9bQKB7bQgqPPae5MSgQn2V6wH+JKcGkuwDUeV
         V+rgYUs5T/5s0CxdtHoQSL0gCVmkOxkl5kgZjSl6dIud34aluqEJ8Uwb99eYc8p8m1c2
         yiQe1xK0vmVOV7ap7qMxC2futDMfNVJiK66kZbUGEfXrpQcPYnt3fyCS4l4KLLgcFQ8n
         mUV0D4MsAgzrINI+3DdTAvcFEyG/MVFDY9Ndi++zV6mZS3Ab38+ypSexasCl/kqQvBfn
         n1ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798310336; x=1798915136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
        b=hn/M9F/BM6O8qStkXvy0HK5m2eoSkdsjwEQkYP9F/wi9wH+saSweU7VRFirWwPJOsq
         s+qC5GiL8btwykgIlP6lLizWlJRmKtwHy3F717W9WqE+Q49ESsiBCgby2RjV25AefWp1
         FIcmx3CVrn9J9uAH7z9VrFYC9NzW9tmqEqSnbApKdBLEp25o4yRqnF/squI7czAHmcCb
         E69nRaNf5LmQs6VNrJBph9CjjmKU1tD00DULLe8hENNpODXOd+naShfTmM3e86YEVC6l
         x9LftvInVM2aOD+kdErZS4ANYqlN9yRZssZNx4wlT1UJV31TQRNwt6lYsks7U0kKeYob
         UODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310336; x=1798915136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
        b=Hduo+nlPBe+t83Ae+bEitKPR5kom5rj3kNbgF9Ya/XY671D4q1PxnqL7/pq03q+t9B
         xrbCSumdP5PiwTroOw8Q2nCNIcaENBBbKDOCajDs8ElM6xETMt7uOtaNIL5llBwP0hHV
         7fFrQIU7l+Jpen7qN//PDa1yjdO/9am6aVFYbyME4dR+g0BSR3yRMvbebxhkdlhiwJrK
         2pVmAphG7oYcXmHgKltVgfOf6FxUPvGaAUIw4M5VyhwNFClZq9J6RBQrRtpzxaUb8q6D
         mou+cpf8p5+cfPzkWjW0TxWdMWUCderHraWA8kMoEY49/PKoxEsrSEQJuLYP3KQUnMko
         8zWA==
X-Forwarded-Encrypted: i=1; AL+hErHsRurOyjKccLj+5FJVHNUhWoo+1X2mkbTyFtSZ/9HE9yLvUd918ZJnnN9xi0+TCA94DlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uExsdjmmMAwV2QLKm6e8aKEpVWnSQUwmedO2FgSwTsKwGwBn7AA
	OPhfmSy5une8JYbPaHNbPFMzd0HPx+rZIZAAbEYJ+Q4IfZvenuOqdFW85FP5mEp5XMztuOrfTYZ
	V69vrp1QYoREQ7Qh4tw5JZ8IamtJWkaMFedgL8zeT
X-Gm-Gg: AZFdTZcEsc9FbFZSPPxOPPvLaDNgh8pvbYwVIzJ2ISAhb9fLPETZXrf4C+9y5/eYY25
	OBF1NewpuEIOBhDBLJrC7U0PlnwFOocI7lQ0xrI6gKbWuw3nJH3BFoRAu0Z/skAmy/pSPkWsHCc
	Sfip5Dph5pFDZ/QfYn7X+12VHaAmta35zdikr3OkhzOcp/P8Pd7xt5SfH+J98Wpz+qB6CPp6IbU
	rdNuumhP6L1kQ0lVKJKF1NJYY8Hy98Inwz6jhmRG0LixB8Tazf8/n0NLvqVUiPbzTx3p8O5ynKX
	IRsmh642piknsZtHgEmWwjuSlLNuH6Df12jPGs+OcIOrpAOWhgVWajuUPLx4dOzfPlpSrQ5lUZJ
	FRc0d44YGMOr8Rd3yb/W0UL6rVbbFWy9Zm4CMub14BqrdcisxUC7PXADzz/oKvg6FvpB/CMTuNx
	Aw5Iau+1oK2M+/Yg==
X-Received: by 2002:a05:600c:8708:b0:4bd:c09c:eb4b with SMTP id
 5b1f17b1804b1-4bdceadb811mr2984125e9.15.1798310335968; Sat, 26 Dec 2026
 10:38:55 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com> <20261226151801.371978-3-aaron.ilift@gmail.com>
In-Reply-To: <20261226151801.371978-3-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 10:38:43 -0800
X-Gm-Features: Aa3M54rc8dOSY8yT0QgBqMbJMmbRD989MSYC9Pb32WVSsNxwgIAitCJMK8i1ZH4
Message-ID: <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
To: Aaron Lloyd <aaron.ilift@gmail.com>
Cc: Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumits@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Qiliang Yuan <odys.yuan@gmail.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	Aaron Lloyd <aaron@iterationlab.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 7:18=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com>=
 wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> Ask for one retry of the first buffer, read to the end and check that the
> next read() doesn't run the program again. Without the fix, the iterator
> starts over from the first buffer:
>
>   subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
>       runs after the end: actual 5 !=3D expected 3
>   #135/5   dmabuf_iter/retry:FAIL
>
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
> ---
>  .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
>  .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
>  2 files changed, 29 insertions(+)
>
> diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools=
/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> index 1a5dc1adae73..f6f1acb1623c 100644
> --- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> +++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> @@ -265,6 +265,24 @@ static void subtest_dmabuf_iter_check_open_coded(str=
uct dmabuf_iter *skel, int m
>         } while (bpf_map_get_next_key(map_fd, key, key));
>  }
>
> +static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
> +{
> +       int iter_fd, runs;
> +       char buf;
> +
> +       iter_fd =3D bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry=
));
> +       if (!ASSERT_OK_FD(iter_fd, "iter_create"))
> +               return;
> +
> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry"=
);
> +       ASSERT_EQ(errno, EAGAIN, "errno");
> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end")=
;
> +       runs =3D skel->bss->runs;

How about adding a named constant like NUM_TEST_BUFFERS and doing this
as well here: ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs")

If the retry hit EOF without resuming for some reason, the test would
still pass without it.

> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the en=
d");
> +       ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
> +       close(iter_fd);
> +}
> +
>  void test_dmabuf_iter(void)
>  {
>         struct dmabuf_iter *skel =3D NULL;
> @@ -315,6 +333,8 @@ void test_dmabuf_iter(void)
>         }
>         if (test__start_subtest("open_coded"))
>                 subtest_dmabuf_iter_check_open_coded(skel, map_fd);
> +       if (test__start_subtest("retry"))
> +               subtest_dmabuf_iter_check_retry(skel);
>
>  destroy:
>         destroy_test_buffers();
> diff --git a/tools/testing/selftests/bpf/progs/dmabuf_iter.c b/tools/test=
ing/selftests/bpf/progs/dmabuf_iter.c
> index 9cbb7442646e..d4da81d52478 100644
> --- a/tools/testing/selftests/bpf/progs/dmabuf_iter.c
> +++ b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
> @@ -59,6 +59,15 @@ int dmabuf_collector(struct bpf_iter__dmabuf *ctx)
>         return 0;
>  }
>
> +int runs;
> +
> +SEC("iter/dmabuf")
> +int dmabuf_retry(struct bpf_iter__dmabuf *ctx)
> +{
> +       /* Ask for one retry of the first buffer */
> +       return runs++ =3D=3D 0;
> +}
> +
>  SEC("syscall")
>  int iter_dmabuf_for_each(const void *ctx)
>  {
> --
> 2.53.0
>
