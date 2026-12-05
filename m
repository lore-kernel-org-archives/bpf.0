Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796466308;
	b=R+Iu7ZkHVS6tDARghF7I36t1SCzEEPLWuJa12Gum2Da8ggHCicFyef4svl2QI7t+35VS
	 JxS0riY7e1z6sbC1bAcySKCUhSda1cBFEErKxyqfXRXUJt0s89tdDe37oUcdsWPgJnqGX
	 Q9/wxQPM2BChMm85pxI9pHOx2Rmv1o8nb9vYcoOTeDdj3TMXB3Pc3BOIIu6UXsTa0PlrZ
	 VRZ04DkdjA8T44NubVnZ3u7THGYlZb0/dv7UtwJCemYWi77l+N0VGIUOBxFqxeTyypwvs
	 Z+1g3Csk4s9k70POscQHi95T/QcDGTSdXwdEOfDmBEAlOVYXe+5QjWqqe3faRTVgWbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
	b=r2N6TxiwT2KoS0GE5wXj+EkJGBx3Fqe0IBjPx2stR+tbF1KtFj11CaGkrhQEflNj17oJ
	 wGcrbQx9BmlkTJdn/vS1RkghTFw089XkaA3g5TxZ5j4tXtAnyGxVE7tlVfcux4ghUZG2h
	 WGaRGzYld+cJ6eqKYZdfuaE7R9dSh2LpC/cyvqrFopCvzrWizK2edveWr+e3Qkn+3irCA
	 pDqq7FbbzNb1hFpLbwElfBEuLy2W54Woiag2hZt5Xf/IDANkhC69orEfB4IubdfNtD+1A
	 zH7uOtGk8Mfeg+5DiFLjLXuLuv5nfKJzf92/uSvZN3IN4HmTHH1Qz5zr6ZwtXo3KxvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2tjiQWO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06094606A332
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 10:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06094606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2tjiQWO
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b503e2a87bso17229077b3.3
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 02:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466307; cv=none;
        d=google.com; s=arc-20260327;
        b=fKyeQne4nnzcu+Q6xFU1sND6EhAqYfxEo4RTO/hPPrWdvK94JEK2U1RkdgNHMDmqCM
         dMmZtI5AlbTJDt15u5xAGyFix7wejvSEslJ7vZEgcr53OPtZALSGHKLdjYm40x8X+H5F
         PHnLmMSAXeRXp7YOZehJEkULxwZ9TQm04AY3cgK43DNyrnUQMj1Ri5ipOKmlJsTMb+Yb
         tZ5VZpndPoFKuXZLh4x0a/ezrYiMNTR4IlfdSE8edFYLB28jcXuEwcp6dGU9MVkuv9MH
         E+aMOM+gitdqeQI7OPfKUySMgFTAjSaxIhh/36GD6F5BHB1L8lRq8PCuEK/guWRek2qy
         XhMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        fh=mFBI9xXOf6oaJvWkUVSxqJjRCGEE8Uu32JYq2MsNW8I=;
        b=MxuEWzMglW49NVuQ2svdxw8P55v9PPzkotOwW9T6CcdCspc3B2C+r2Q6cjCtcFH10u
         l6SLncNEVx8PYIfgMwqOlCuRp3mIypKhorYWKlPg2UO0KTGa0DC6clbP+3av1Zpf34TS
         aFDP0S0J99lhS0xrgoMr+kNEh12v/o2be/gRU52DgDaxyi32YIdzg+gftujbOpEyuirS
         1NsyDAIYkyUjb7GF51ewgm7mK46Wd6OxaCDWCMFbAbVp141k9LDXfQx6rtuEApjRIprn
         gT0oKl7cex8PWlpsGvde0MMY8XYEc6uDW4z7T1hXEcjHGgrGf3YS5no3qWXRgprbQzX9
         MjnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466307; x=1797071107; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        b=C2tjiQWO2DokFd2lAUv/W/tcWuqZf3SdPF28aVOVlLKCRgwqXW1QHH/6nkImkR8VwJ
         QZajAxLmn9ubCOHXgOwqyOrbB/tEFhVQuE9rOZULWGP4ZZYBC4y1GyAEJyTIzJP73J1D
         jsYMkr073GVQsSdBelLzqLK8dHujuK9kfvpqHcHArU3Jve2YE41X1YVZlPZybSblOTTn
         oFOeEhSIbsn4A2fFKCSPuNU8Lt7FT47dftQd3QhpFvkmM75fz52G123ch4cRJZQyAWXb
         v+229ycgSfztQ0atxd6ipxjXNAjUyVpfLzjEoKnn0IEO2DKYzFXZa17YPP5avH1phn21
         k8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466307; x=1797071107;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        b=wp5iariF4N2ZQo1XMJBFxUK+reKhy/Y5EqMQEFfdu0M8/5gzdyAO7dvGZQjnJKTs8O
         qZMmVq1BW96T58XuCr74QeQ/RKX1O7z64gwYZl9eRCLtOEU7yARnr442iLB6akyjrhe1
         pQUs5AjW5ZY5Txj64g6+91SRxNfEOT/pcLKddX/gJltW7y8GEemewkED0k+27ai13L7T
         NqrhNyc7vkMy9qletN6jMkAEQSRe155vEsuulgUYrXEvvKv57utEGS6eBbYt3UCrC6vx
         7zIMivpGOLX4Sro9VXWYP5sCgrdtQHyCz0jHd+3ulLPSQvQCQt7yhjjlEwh81wjyOqhL
         YunQ==
X-Forwarded-Encrypted: i=1; AL+hErGwN12zEMrOl42dSA9q5HoZROkz9jZGTp7dwQobEn8zeqV3WbPoiVD2/6BXIdrRWqgNRHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/RlXFSpgLXzEzBqyocF2g+nj9F2kfQLYGmg5X/KmUsKGy2CPy
	wu8Kh4q+rvy/fdlNT9Z2lnIm2lcZQP8iVGooo7lkTUgFsZ55oO5Ooo5w2WmZIWpxsEdWhCL/G5I
	OenQjHG9O3mqkGvo6f9bqfXG4ZjMc5gA=
X-Gm-Gg: AZFdTZfSGUr9Cr2MIkr8bpDzDbw3/3qU9gQ6BJUJt/0k4eCv7uWVDtcn5HnXlpU+kJi
	jq6rVMSKEeqU563Gt7REmDZWOx9BjdmNhT5r/2+vofngnWMr6Onra85cSLyJdZMtbmiRM8OdpZy
	lTEXfEXPhq3Uu7xOmTcM7OqY2H+UiiPoY3IqrKyYfjx3aib41KGd0l1rsMFWTpYUYT8SRBj4Lg7
	9HcXa0zzVgX82zgX1BuKmpYFp5M1jXtxYy76ysxvet81TR8SydSLu8c8m6RxOdCoPGl1ffR9Lv4
	KIW84wijfNQlKuYNh0aIXsUJyHWnMtYJVQAAldbaZpqX5RQstKwzjpUZO1zLFR2uUae4BWRiS8y
	A7+qiYSewYFjcnbEgQP/BbRKZz68rBDJHqpMth9s5me7EbcuXZGr6lMfT5VQSl7VyGaOpp78=
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2e1 with SMTP id
 00721157ae682-8b659dc869fmr27087597b3.3.1796466306864; Sat, 05 Dec 2026
 02:25:06 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
 <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
 <axNoQfXHYj0K1nOl@google.com> <CAMw=ZnTZp_MZKfi4mfwA-A0PXWu5rgRtYuzVYRe8p-RfaMKjaA@mail.gmail.com>
 <20261205-hetzen-zeugnis-obsolet-2b351f2b3ecf@brauner>
In-Reply-To: <20261205-hetzen-zeugnis-obsolet-2b351f2b3ecf@brauner>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 10:24:55 +0000
X-Gm-Features: Aa3M54qiCyb7UR69X4gC7FX5PYVx3eFJ3TUxOdwsw-N_KoyJkhVcH37JYwtHB0Q
Message-ID: <CAMw=ZnQ055NOk0iiSqO+x8=h47so=dkimfZseU7eLW=4DsHG8Q@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Christian Brauner <brauner@kernel.org>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, paul@paul-moore.com, andrii@kernel.org, 
	ast@kernel.org, bpf@vger.kernel.org, casey@schaufler-ca.com, 
	daniel@iogearbox.net, eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, 
	jmorris@namei.org, john.fastabend@gmail.com, jolsa@kernel.org, 
	kpsingh@kernel.org, kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, 
	Lennart Poettering <lennart@poettering.net>
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 10:14, Christian Brauner <brauner@kernel.org> wrote:
>
> On Sat, Dec 05, 2026 at 01:42:24AM +0000, Luca Boccassi wrote:
> > On Sat, 5 Dec 2026 at 01:29, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > >
> > > On Sat, 05 Dec 2026 01:15:00 +0000, Luca Boccassi wrote:
> > > > On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > > > >
> > > > > On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > > > > > Hi Kuniyuki,
> > > > > >
> > > > > > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
> > > > >
> > > > > Hmmm ... ??
> > > > >
> > > > > I remember Christian and Lennart didn't want the filtering
> > > > > capability with BPF and rather preferred just a socket option
> > > > > for all or nothing.
> > > > >
> > > > > What has been changed then ?  Any context ?
> > > >
> > > > I wasn't part of those talks, but what happened is that AI tools
> > > > figured out FUSE exists, and our security issue tracker is keeling
> > > > over :-)
> > > > So we really need to be able to install sender-side filters to stop
> > > > certain types of FDs, like FUSE ones, from being sent in the first
> > > > place...
> > >
> > > What's the preferred API ?
> > >
> > > e.g. the app wants to preserve fd order, etc.
> >
> > Given the typical way these protocols are constructed is that an index
> > of each FD to identify it is passed in some custom format in the
> > message buffer, which means it's unrealistic the filter could do
> > something about it, I think the sensible way would be to preserve the
> > order, and if the Nth FD is dropped, every (eventual) FD past it is
> > dropped as well, and the FD counter is updated to reflect this? The
> > in-band index is typically checked against the received FD count, so
> > this should work out of the box.
> >
> > E.g. if 4 FDs are sent, and the filter drops the 2nd, the 3rd and 4th
> > are dropped too, while the 1st one still goes through, and the message
> > has a FD count of 1.
>
> That makes the API less useful. I would also like to use it to do
> request filtering. Say someone sends me a file with a socket xattr set
> or a pidfd xattr set - both of which can be read locklessly - then I
> want to reject the file descriptors for requests I don't intend to
> handle based on that xattr (and not for security reasons per se). They
> can be in the middle of the array. So we should simply set a -EBADF
> sentinel for the fds for the files that we dropped. Then the order is
> preserved naturally. We should probably also raise a flag so that the
> receiver can see that fds were dropped and said flag shouldn't indicate
> failure.

I didn't know swapping the fd for EBADF was possible, that sounds
indeed better yes
