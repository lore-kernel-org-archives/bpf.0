Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765834;
	b=47Y00etlOb/k8AvkU8uD1Uwls2cpF/zJ97OOnjsNCCxFYp8quQ26fp9UBedCdFURnkwG
	 PHSOR6qXyigvktGXTmjlMQ07E6ZabVvYnfF8/I4XTnfnBYgGBgYPpDdiaXA2Oo3rmZPEd
	 GqU5ZIqSwmgm52DWVj91kOAdQr+5paNEgi4qmnScqtDvTgOWXV1xCMmzJX6YxvEh+Xmps
	 STM33sex5FiiP5A4D3Szv/ttqy8sb8mKTNTZRH7q4JmzGSBsmv6OQJwlNo4ADXLx4KWd0
	 s2nSasyap3SwlAVlUMPZtNg9ZG93Qxo0iriTitI15cmLo9yQ6aOfpldEYczhdFoQkeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
	b=MAOzhPXQ0C3DHHqDKMi8PZpmXY2XQIkVHccvrN5dmSh1ZtOVTIR891oYQY7r9d03jc1H
	 JxjgUnQjvBAmy9Q1P7dyYTQ3Do5PZ71p1gmMkNrl2UO3d2XjFg0uGpjgonwfnDFEDaFjF
	 T1BF4PcoxYCgsJGwmSxLCsYu9n3ovTMfColHCLKHR+Hh6obA37WNma//QsvnoqaBzcY2K
	 1IzIZ+zkk0FKfLaOVWTg3QsXterb/Nu/8psG+i7zXdH7X+0K1cjDRCSoD86ZGCU+YGO2z
	 JCAny/6NLzg5TXs3jY0tULSmimJIwHLViVrlSRxIJKpvRkKG7Kd0F/RHdsk45g730xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="IyPLt/Xk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117A2606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IyPLt/Xk
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso2044005ad.0
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 13:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765832; cv=none;
        d=google.com; s=arc-20260327;
        b=ML5jdDAG+lYIOFde+c5qCydom9DtDhGQ7mtl97cEXBaOYgGLXMg+r0RQm0feMFhwpX
         CYJcs+y1zwY60cS3dCeXIFXLZN1YVgoCUGnLPWASv1Qi/kSwi1M/2RD8aKDKKXGPWShB
         JnEbnWXd3peY7Z971ztWoc2pRMauy8967hzTwqoss7ke0GbyRHlnZqZ6sejt/q/ktLIn
         YGXrRbBepcwe6tSHlfnpdmPUKeq8JbDRvmMTrKWDyzfIHHdW+HH/opmzM/rgMWzQOwUA
         EdLxrXQ8TUoI4Oa1qD+BvjnAPZFeciOBSSdP+DJQvdD1xJCON9qTzA9jl768SWPVgLHa
         8bQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        fh=v5NcHXCw7dXDNBot0oJCJXkmJzYLqJw77L9NTHhFeuU=;
        b=ImQzyfNuAamcXeod/lNpUujlpRpPsBl5qffG1Jd/9NrwrHZrUMAaM3OilR9Sb3f5qO
         qk61K+j/2pzbfdwc01E+D5fvWKAvrowvDdJqhsmWiv4GoNz1GvYh+UtaP2eN49aIMGG7
         vcwgq6ymh5VTwRaCi+hSVxIIfayJjf3cvktSPPrYtqVg7b4ggPPtADUClS8lgww3lhd7
         WKsYHwWO+UvFOdO7CepwCDN2eodwzuMY3Wf0KP0y3hirdBbszuzUpC8V8KLlnG8CBkoy
         RgIBPoQMlWnPs4mO3fvIRnYqVRU0aa/qS0P4e9ymuMdfAtVC8p578mYWEGn5+EIMNOi3
         CIag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765832; x=1797370632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=IyPLt/XkbFncc3z5CqaiXhMaoLvcXYfSaeJ+5FwLNgP1bHOMA/hSndNmNax9RYzl/t
         IvTf1x37vV5tnpfTuCHKzY7AilyS+4ymUp4pTiLmGFFOWNIzNGX8ENnio6p9f6OInsKi
         jdHGc5OJ6ShJe1+vQhB5DdQ9hiLtuKc6Ui7KEKcPMh8k4slVeNrzvobKkPr0ix9B9Y/y
         mUlyMXnnAmoe6qFrxon7a5Av4j1bCBIbNZw+5DTMbIdrDtvFeWyM3WVsxwWRJ7b2TgAX
         YvtEqkcyxhLPZtklb/TzFkYR4KJ9FZjxHk7OFFCj15dj0LsR5RARK8oOiO2OudynQADO
         BtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765832; x=1797370632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=KGjmp1MD3amiXr9/BcGKjrfYsyrR93vDL/bvdefey/rNEWtgFNUovppNQS55conmBl
         JKDuT9I8IqB3KmczFF3AM+JRzaLiH7JCZGwgs9ZMR5WSefIOhLMtaE+YtiNROq8Z9rNr
         wF0u38EjAMFLSsnRrU41Ld7IdqRkf4ieu7iyTUM79iYK3AAz1IpwO2VE+Nj5wRB4KWOS
         6xv+AmqmpnOhgV8X6hIw8GC92gbvzSFzGAzO8Mx6iGIFGUv0tFfOJ8lt0pY143Gqq9xX
         /8WfpTbveqBMN8jqJupL5aJwOZ5IlunxpEGDJW71DkWQbOtK0np+EIBRmItZl+W3b5G/
         RMpw==
X-Forwarded-Encrypted: i=1; AL+hErHvwjSeKbmzTpFQHhWfDnIvax4vTouBWb2ecH+Zy0VZcmGDTopHlAuO3Y7keZysZKE42Ng=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7V2ysBSpPdbyrNsNVi4vgJjzDFHNqNyZ+00tki1+bVSH9N0CJ
	tf1tG9k6q7cEmNwpZfwf8ehNGbzVUz1DXH2PLf1ff6SJ6EwnUQR1HcdWmZzigtxk7L5M6q9GeUj
	u2kHMIxw6nC+ukQllzvDPLHeSj6dJcomunoP9EP4m
X-Gm-Gg: AZFdTZfoOmXUqStM9xhsu+eretaJtn87rARgz8L+DsLagQXz185pBczkEsoYWmjKSCv
	4Yxuwl8bNeG3w65GzZR1mqTH30b1T/PyUo1NNbxDMUg0vMNArIENGNjoV06Is3oU3yaGutucr2d
	o03MCOGqSvqNA4mU64DC+H1O7Rf/z3zGurK9WO8LtSksuvWvIM1V2e3pOMLzlimNSFmeyGifO43
	A44uwJvpYjYPPPz1ZpiF43gMntQF7SZu4MiKoi1l74jVTjMuLUU14jckX2wJzhLO6qjtNx5YRkL
	jGNgNSOoDWdrYl32W/9uQFG8wNYErznXHVGcupwoYGbX/+p/Q5Zy+sOsAkStf/owQv3BwAvxhdb
	iQYqWNNGM63Y+NzYZebPvjJNjO3Qy7KCL/R7ffa3Q7x55iqFMt+cM0MHcnsaeJpblxTFv
X-Received: by 2002:a17:902:f291:b0:2f3:ff8d:10fa with SMTP id
 d9443c01a7336-2f42c58b877mr3098845ad.36.1796765832386; Tue, 08 Dec 2026
 13:37:12 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com> <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
In-Reply-To: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:37:00 -0500
X-Gm-Features: Aa3M54oQWLI2kT0fA5VcihjQJeV0x059coQjZHZFc4LAXIQBXjbZ8lO2rGtbJwo
Message-ID: <CAHC9VhQYLnBMFKHxnc29sOuMXbujCHX=v4UXx3nF0nB9iiT3Yw@mail.gmail.com>
Subject: Re: [PATCH v7 11/20] digest_cache: Populate the digest cache from a
 digest list
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org, 
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com, 
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, 
	selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, 
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com, 
	linux-integrity@vger.kernel.org, pbrobinson@gmail.com, zbyszek@in.waw.pl, 
	hch@lst.de, mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com, 
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com, 
	lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net, 
	Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:01=E2=80=AFAM Roberto Sassu
<roberto.sassu@huaweicloud.com> wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
>
> Introduce digest_cache_populate() to populate the digest cache from a
> digest list. Call it from digest_cache_init() if the inode is a regular
> file.
>
> It opens the file, adds a file/digest_cache pair to the digest_cache_file=
s
> xarray, so that digest_cache_from_file() can retrieve the digest cache fr=
om
> the file, and schedules a work to read the content (with new file type
> READING_DIGEST_LIST, so that it can be mapped to a new hook in IMA; for n=
ow
> handle it in SELinux and IPE). Scheduling a work solves the problem of
> kernel_read_file() returning -EINTR.
>
> Once the work is done, this function removes the file/digest cache pair
> from the xarray, calls digest_cache_strip_modsig() to strip a module-styl=
e
> appended signature, if present, and finally calls
> digest_cache_parse_digest_list() to parse the data.
>
> digest_cache_strip_modsig() does not verify the signature, it just preven=
ts
> parsing from failing due to the unexpected data. Data verification alread=
y
> occurred during the kernel_read_file() call.
>
> The -ENOMEM, -ETXTBSY, -EBUSY, -EAGAIN, -EINTR and -ENOKEY errors are
> considered transient and cause the INVALID_CLEAR flag to be set in the
> digest cache, so that dig_owner is replaced at the next
> digest_cache_create() call. The remaining errors are considered permanent
> and cause INVALID_KEEP to be set, so that dig_owner is kept in the inode
> mark and the population is not retried.
>
> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> ---
>  fs/digest_cache/Makefile         |   2 +-
>  fs/digest_cache/internal.h       |  26 ++++++
>  fs/digest_cache/main.c           |  37 +++++++++
>  fs/digest_cache/modsig.c         |  67 ++++++++++++++++
>  fs/digest_cache/populate.c       | 131 +++++++++++++++++++++++++++++++
>  include/linux/kernel_read_file.h |   1 +
>  security/ipe/hooks.c             |   4 +
>  security/selinux/hooks.c         |   4 +-
>  8 files changed, 269 insertions(+), 3 deletions(-)
>  create mode 100644 fs/digest_cache/modsig.c
>  create mode 100644 fs/digest_cache/populate.c

...

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 3f4a6ddee322..f294a47586e9 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -4528,7 +4528,7 @@ static int selinux_kernel_read_file(struct file *fi=
le,
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
>                          "New kernel_read_file_id introduced; update SELi=
nux!");
>
>         switch (id) {
> @@ -4565,7 +4565,7 @@ static int selinux_kernel_load_data(enum kernel_loa=
d_data_id id, bool contents)
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
>                          "New kernel_load_data_id introduced; update SELi=
nux!");
>
>         switch (id) {

Instead of just bumping the BUILD_BUG_ON_MSG() test, we should add a
READING_DIGEST_LIST case to both selinux_kernel_read_file() and
selinux_kernel_load_data().  In both cases the code would be just
three lines, looking something like this:

  case READING_DIGEST_LIST:
    rc =3D selinux_kernel_load_file_file(file, SYSTEM__DIGEST_LIST);
    break;

... you would also need to add the "digest_list" permission to the
system object class, but that's a one-liner in
security/selinux/include/classmap.h:

  { "system",
    { "ipc_info", ..., "digest_list", NULL } },

--=20
paul-moore.com
