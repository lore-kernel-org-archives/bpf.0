Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838329;
	b=FS2bupfbKXo+y9UfPJRg1E6YJTx6iOBAQH1g+qGvUeNfFF6WpcOQGjN3XZ2aifI6Ui/D
	 iZ8LMtaiRkfRBgmEBQE4oMUay/dUeEWw87ys6s74BqwmD+0m+DwliXvAqjlHGJ6+VFt1Z
	 vMqqqh8W8M5/nxybTdnygMORo7igTJWde4yMMhcnkncBrfDktPwTpiPn/hj9ZPR0yp6B9
	 5OX1HNNo7MVmG7XJArYQQ5Yis/pCsDs2rNgd5NVldQUv2TfWs0WxKQ/6JOrVxyfvtcMBd
	 wmpAHDKEabfzzCwNmM4ZcJBhaa7hK7vmdKKLZ7b+qM1mIc51a1vBo9+JNswhEpmJ5Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
	b=WK2XS3gn01paTdGaYLQ3M5xmdmPbrHdBUc3WeMjC8U5lsyosYCuQTS6qQWCFlc0As0Yj
	 C3e4VOHjXtXevfTfVbjFxtLaILDpT6Y2ym9IXnQnNRWNtIdhTmqGm/hV3ucmrCUHAwW7a
	 h8rqMIDlsau1n+u+6n/Iu7AkvEaFFp3dFR+ZxLTnaHrvi7R+m19DvRnhk2vSlI6V7PI9O
	 xIIVKVasOh5Cw5DICtBibyGRH9k0UdWZoQQST+6xcSm1WdoXgARmukEIxp6W+Sld+4Ndf
	 YROADKHY9FqvClO8qV6OedZ1wULLosVEm+GCcuvpK3ojHbN+4SIRk/ojnDaDAhTKAcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DgLu3uvx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1A1606A32A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 17:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1A1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DgLu3uvx
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5587af3de8so199370566b.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 09:45:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838327; cv=none;
        d=google.com; s=arc-20260327;
        b=kybdPXJY+wkHQ2sUlVpOd5esFChs/54tmBCRm9L+6PuWkAHmfs4NLYIkRPDzfm8ZD0
         uNlKsPYPG5FPuclgCeXnXL5kTcRfQEUHt5Rh0TE72miZQQISJxiIx/q+cTmjXqHtIQxd
         Ll+A4j+Mm3EFvjQIl6RA4ucAJIo75X5Oph/IY5Xp6B1ArnGRb+7oUxTSn/F2QnICJF2f
         MzCAdB1V1o74gLooddWJeC9e9CzLty8Scp5dQkmv33ej3zClAa/1FMQwFSpTt1NbYvNW
         s+kJidOmGHexoiizs4jeVd87wTuxcxRxlGkBsJJVZDPqAeJx4ZusTvCxS3RKFNoew/8x
         wdng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        fh=zbJ/xVv8kWHlJRlECS+LvGYLdV8MmzsHk4YWqcBK+lE=;
        b=ceJ1XsUKOZE4xqKmoUYSEVlaVIzpIX4c5O766Is9I3e3y/bl1Lau7MqbeStPoTIMPz
         nhQvLxqY0yOLpACcTWP3tvffUSbQmEavfaIE+gkyCui922tSUE9ncfb7fSsbrQ16lQXB
         vd4c4IgejzCiTuCemQbCQRfGyCKTQBprNSdNhAB7wElECeqtAjGNFV6fciJt2wNBsDPH
         u7fMHa/JDhGXxqLEYsEvr1GkBtQazL9DFZBDxpcXP2zzFAQ1XY1mBb+Izh+bMP9hVmpX
         Ixh/hqC+SdhiuHHQ+rVEbOSQI8QrTLFpkP/p/zq6NnrP3ODzLN/rf7oWWce0qsmaezRR
         +34g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838327; x=1797443127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=DgLu3uvx/zY5tswmc335rR69zzkqCpza3RJHg+2ZeRgI6eN34SYz/OewBB+DwrKyvU
         PONQpu7zb2VcoP+oRITN57OyvLopQl5O6xAA6x4jzPA2mwgiVHGZKc5EsYgc4cR/RQ70
         hoOgUT2Aq2h98bhf8dyaWn/PgkLRa+TBxEaUJevxEEgW8/HAyRvKzEIblAchSTX7M4CP
         KFJFAhJu1lZi32T2jtIFmfH6z7Dip9sR1fM7WWchAHG3iTOaWmpsly9UVQ8i7kPH1LGp
         yGYr2z2uf06llufZT5qNJDNQLlO5+kIguyXNL/JAxHnx7qgBE2dLskPAZEIgciBRwEXk
         H3KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838327; x=1797443127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=JT0AApD8XkNtB28+yzbL7syz6GUh4yyqpPMFvTEuL2kNCIRo79pfbcpvGsOZ2/QnCh
         cPma8T1tJQC1sLu+IabB3J5kMzh2LDcdJs7fqjzRlQ3gWyROtmNIO1C+LSnkXqfeSP/b
         g5iy0eZ6haX4PG4/V5SuLyGd5nGSpvBrDydutawDThWO6JT90g6ZtZtjHPfSFLih7EUj
         YuxfQ0YD1qzONYn0YHp9X/01wtsRupefxhHouIfhx5G7fAADkVHiNrl/sPmnOht7pC5e
         /zGTSJ3mNLUBLD1Ul72U6SGLE0/JzBJk1eqharrSK4HYn0SBQ8dUuQyInFZIdznYR9t9
         +9Pw==
X-Forwarded-Encrypted: i=1; AL+hErGJHbjQ67zi0zG9cNc6Hb5iGmRIjEsuYbNqNQ2oqHaC5SjvoW942vA6xJG9D69XC5JNG/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJhh5qeOjkAZ7PhfylxBjHBkIPt8iUd2rcqOqSZF4jb5KEJqte
	3aGIdX3fsIDYDmFzsyCMbs8zzUoprGwP5PGKvd58vMmeILQdUcIrF4Yp2CRpzHaXV/RPVN+GAF3
	PZtvHgxVJUcZBcRpKHc9fVg8zU6Il1xa49MfO5X6N
X-Gm-Gg: AZFdTZfsIIzRiumAC2yPVHkK0bnwHQk5bNnsrKEtF6Rgez0TsLHAyZviMEukkhSBlJn
	d9KGa69KJOTWeoMLc1k3YGVySaxGGeM0v305uIwAq0p8R+oOzjYMEOWsr17A3NQtwYd8oBbX1lz
	Pulox0mQa9zbf13CRwmp8lmVU1WcL10nSxSwpPJVvvDIFMUmCxI0GcdRSxZfrdDSY5A1e8qxl2f
	sLIssiRGgHgo3DbdRgA52dWGZfNnQSz5y1DbidyfdynlGtCep/SYhZfTHHzoSHdoGrpjcQFnZbF
	vh7CAue+CnGLnAGYdnE3YfSY38OQNs/tmuF//E5BTKZ6RrONKaqd1nz3zyWUzp00Mefg1eGLPg7
	cX5+6f+7IeVaJHaUTPc9LpUEstG9oJ4JVtwk0OpA7mvkj9hVcCe9h79XhAPBkta9SOdW5Whu09s
	G5R6GWDiesGx9ky5DKYamoXkDT46eaTOAsIC5w8GmSS2lBgy+F0JxyfG7Wo//8sdsWUpWm7mf4W
	Sp51z/A//KNvXEhvJUPI2LndSD2gkOVRg==
X-Received: by 2002:a17:907:eb06:b0:c55:8f9e:ad18 with SMTP id
 a640c23a62f3a-c55965bbc23mr187453266b.30.1796838326415; Wed, 09 Dec 2026
 09:45:26 -0800 (PST)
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
 <20261209163830.476066-9-jthoughton@google.com> <sashiko-outbox-259200@kernel.org>
In-Reply-To: <sashiko-outbox-259200@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:44:49 -0500
X-Gm-Features: Aa3M54osf88nE0Xx-jlRmz2nZRSHosyDyhZ2PmU4mD82WaMsspTVdgxFVNFbaSY
Message-ID: <CADrL8HU2XkchWg3dVFi+H4AyZhQ7FVGA9nUKc4nbJ4xf4eV=VQ@mail.gmail.com>
Subject: Re: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses
 without an mm
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:54=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] uaccess: missing uaccess_without_mm() in iov_iter csum user copy
>   helpers
> --
>
> commit 8fcfcc51ba3a57d7c9ce7ad32ca5fdb886abcd66
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn on more user accesses without an mm
>
> This commit adds uaccess_without_mm() checks to strnlen_user(),
> check_zeroed_user(), and four iov_iter user copy helpers in lib/iov_iter.=
c
> so they warn and fail when current->mm is NULL.
>
> > diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> > index 61055cce3f421..1738abf9a6131 100644
> > --- a/lib/iov_iter.c
> > +++ b/lib/iov_iter.c
> > @@ -204,6 +204,8 @@ static __always_inline
> >  size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
> >                           size_t len, void *from, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       if (access_ok(iter_to, len)) {
> >               from +=3D progress;
> >               instrument_copy_to_user(iter_to, from, len);
> > @@ -277,6 +279,8 @@ static __always_inline
> >  size_t copy_from_user_iter_nocache(void __user *iter_from, size_t prog=
ress,
> >                                  size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_inatomic_nontemporal(to + progress, iter_fr=
om, len);
> >  }
> >
> > @@ -296,6 +300,8 @@ static __always_inline
> >  size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t p=
rogress,
> >                                     size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_flushcache(to + progress, iter_from, len);
> >  }
> >
> > @@ -451,6 +457,8 @@ static __always_inline
> >  size_t zero_to_user_iter(void __user *iter_to, size_t progress,
> >                        size_t len, void *priv, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return clear_user(iter_to, len);
> >  }
> >
>
> [Severity: Low]
> Should copy_to_user_iter_csum() in net/core/datagram.c and
> copy_from_user_iter_csum() in net/core/skbuff.c also check
> uaccess_without_mm()?

Yeah probably, but I'd prefer not to change net code unless I really
have to. I'll leave these untouched unless I get feedback otherwise.
