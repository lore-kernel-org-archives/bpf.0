Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312988;
	b=grbqocA+AaLG9e2le3y3dqjIi4kXLliEayxir7830DYoOXPUZ6THtbLIv0QoOZIwBkww
	 dKHg+eLwhbAhuCWYU5XmzCoN1wKAKfZJR45UT8H/BbhULwEE6Il1pcKLG990sLUyOU9Hd
	 lj0JARdCaOOUZ4nLJKNK585mWUaATbg24SvBw0enTKTlrTyDeX2tpWYiUgt3N8bmM0UQ1
	 2ZreFo6guEDFeCuO9WiOVjE1dj/1RaGNNS3OdhZdcidIfdvGoE9sgzq+ZnA7Hnk1flxWN
	 ZMZmokfKD/LmbbB4lmGEnIhXfdgB0vezIQE1KvE6skJQWIQ/1/7/m3dq2fKQZlzgAkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312988;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=4nbkdl5pVZ6ihvdORg1srJ1mie2swuHuriewFDbUJjI=;
	b=PptmY0gId24XrZsZ8keE70W/lmWLiYXw2HAr4L/og2/CcnWAXbtL4p2nuzO1ueSTqprZ
	 ldhAuitoFQ3kVI47micJ8UmCtVH2J+kZvM00ORSDxWwpF4nFjFAZfhmJJhaF20qScA/W8
	 R2XQiR5JqnMPGl8Hmy+ynDeK6YufAQUHVmKb9eJc196viKO4ZoLx++iM0zs7E2YPs0lf9
	 XKcB5dIQW1xZfoYZXwoYmWn11MHrUrFEeMorOOLME3hOkk8JsXpNfz3uf0ijLSNhw7SwA
	 MlWbhtGiTiV9V3Ft2d74RLpdMMDdSH2gTSEIvTaD2sYW8UyDE+RXfb/tbFKnMkQfKBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iterationlab.io;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9C8606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 19:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iterationlab.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56026665960so64679651cf.2
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 11:23:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312987; x=1798917787;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4nbkdl5pVZ6ihvdORg1srJ1mie2swuHuriewFDbUJjI=;
        b=njlNBfA2xWYB9Hj4VhStJnosGQZD0/q2Km33uQT7Iyqeea8IdjCenFrpHE5MEzev0W
         BHPlsGThOT+3VRORzO29LZjZd7trPQUhlEQCsBZl3lEcttXsXhadnTvPIC8Wtz83VoPl
         YrUCn6DhU4uvYStc6p0g9o0aL2jE80gW568XPCMFhWV3Lz5FvsVPMq1Ro7hBXket2Sdo
         QfAIwDCYgCwdMzvGESUb8OEJIiFC4KgRfO3Ngkm2E7TlP5d9So3JXkq2o7lgzMAFyVql
         O+hU+QkdRiNv6csiwZRXhEW4PJsmJ5lCUMUGE3zkZtVHKFrDUfenVNKNPA0US88SsAtS
         h7rw==
X-Forwarded-Encrypted: i=1; AL+hErEDCOFXlLPHVKVUprk25YwTsVKJypB6rvbIMpFW0/KaLJVjyD6Io5mU1iT7XVtukQoYFbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6VTXy/ZSsVxy1c8B4NHxNTcoDSicUmM27FR1zNzn7WhmDOy0L
	snpca9bcnpDL0Gw0ghgsFcVLiQlYMplZzKfM8o7Qr09CJgfV0IqSNauli0C4xzcn+ic=
X-Gm-Gg: AZFdTZfslTqkgVzU2hOQl7n2mUmrkLRwdJiJ4H1/TXUpQDtBcdPxBFheiMPg1zqjmn0
	b0ZHvZBArheIao8nqgmduAkY/IMC6+cRjG0O5YFsAo2AS436kkRKbGaqp72rq682fNweB4UgW/1
	OhiGG+hHzld4XXRZhX4ZGN/qlM6MgSuMaROTB7hUT2poJduLDSB9Xn0zwcgr3og/mavT17yOcLw
	4CyDWKL4yciSRIneeUkFCx5E4R6vI2t50DexO1Q96wqBgE1COgbGZxUj9dFjnDzXuB3E6YQhwC3
	u6y2M3vKg4WaSG7ymtpARUYgWGk/qHzXiNYpbeszrvMfuS/tiOosElU8oXN0YEThQqzvtUAVGRu
	g9APdtUEXi36tSllVpsK5pFbsIXFTBsZ+gEhLRgZk3uYelbKchwK4HsUYqiMKK6n39n5JD7jWEg
	hgrnL0WCmU6reKHKsJ8fceUmoTLC4fXkQlBv3jrhY/vFBLid2qXXlxB9zklAHHLV5EK+t9gpSPe
	74H1yg4YFE5q8D0j1Fc7pVegT18wvr9r4Ufnlefv9eZVsphIFNXnT2k3Gz4ADw43oVHbBRuSye1
	tuSXKSEVgzhWZJA12o6v+8zjUXdBg5Ha0S82zQb7CaNu4oaXOS785Q1ecb1YmbcS/7xErG97LHg
	pAar9VuJfI8gJZgJ90x2kFenvA0m9oCdX5fzNCDfyARXTxkhFnycNwt2q8oG5G1bCkCpKKI7ROi
	8I9SITdSG0vuI=
X-Received: by 2002:ac8:5e52:0:b0:560:3694:d5c9 with SMTP id d75a77b69052e-5608f4eae46mr286447021cf.48.1798312987419;
        Sat, 26 Dec 2026 11:23:07 -0800 (PST)
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com. [209.85.160.169])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607e13a235sm157960451cf.17.2026.12.26.11.23.07
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 11:23:07 -0800 (PST)
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55eafee7931so59359611cf.3
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 11:23:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEM96PV6ZLrCpjMmW9+oe9ypB1XCMBhQyTAss0tFRZOK/YFA1B+/xN2hmEzRhTU9zqma4o=@vger.kernel.org
X-Received: by 2002:a05:6820:5618:20b0:71c:56d0:be8f with SMTP id
 006d021491bc7-73ac8df15b2mr8367136eaf.81.1798312655372; Sat, 26 Dec 2026
 11:17:35 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
 <20261226151801.371978-3-aaron.ilift@gmail.com> <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
In-Reply-To: <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
From: Aaron <aaron@iterationlab.io>
Date: Sat, 26 Dec 2026 19:17:23 +0000
X-Gmail-Original-Message-ID: <CAPBNqWuPwt0Eg_rzFxOGTryB0J-4FsO_WECvLb81VeLP-XiTQw@mail.gmail.com>
X-Gm-Features: Aa3M54pwItaseE2QyZ-Bm65f4BWVaQEvffHTPFWz48VthftJtxzmFdHAiiJqzew
Message-ID: <CAPBNqWuPwt0Eg_rzFxOGTryB0J-4FsO_WECvLb81VeLP-XiTQw@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
To: "T.J. Mercier" <tjmercier@google.com>
Cc: Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumits@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Qiliang Yuan <odys.yuan@gmail.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 26, 2026 at 6:38 PM T.J. Mercier <tjmercier@google.com> wrote:
> > +static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
> > +{
> > +       int iter_fd, runs;
> > +       char buf;
> > +
> > +       iter_fd = bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry));
> > +       if (!ASSERT_OK_FD(iter_fd, "iter_create"))
> > +               return;
> > +
> > +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry");
> > +       ASSERT_EQ(errno, EAGAIN, "errno");
> > +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end");
> > +       runs = skel->bss->runs;
>
> How about adding a named constant like NUM_TEST_BUFFERS and doing this
> as well here: ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs")
>
> If the retry hit EOF without resuming for some reason, the test would
> still pass without it.

Good catch, I'll add that in v2. Thanks for the review.
