Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677144;
	b=UgpIH70x+1UPOeBN1uHEjaLk+F43E4vD5nv0HO3EpsbWC441ciMN/ttk/bmjGvP9+kFF
	 JRwE1RwoP37IwEdsUiFhCv2KVrcYfeKUqBZAhat5rmvjJBz0g7QQM3StnVQZKN2oMV5yB
	 o2f/aWL4KDNbuPqmr1XtcXfJXm+WVKumeXICbAgUdeYx1ZY97U6doLA8k2sA173DYdeIJ
	 fMUps9A4z3axBZDFCCNN5EOkOaB8O4he9mEMOW2gT3hqkSBGaDwQJR7fPDZEWzBIBqcLx
	 4Qro2UBwhornVhzMNwyuRbuluNtam47sJ2wT477fLSWgZby7SX6xmVwyu3AFpHDyIOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
	b=w7LyaClx1N7tiCCOnc0jfYUhEQS90saeNiQ6OgSgTSuJ4tIMlKFB1OJEb3WG6JNjWj0v
	 NBW2tsFs4udEN91NMJV2dwu73xrax9isU55+9asmb0lqSlF54wnHSV0z8vkcnLlEvHnaS
	 ntm751y8l71/t7R7PnxnOlM8L103T1cyGhHYURiC6hEezIZPgZNdT117dszuSMrYaqAcQ
	 3Iq++tzegFlW1t4Z+LkLFuCuoRYuJXuys5nPT7PJCm+/FMaqdU7M5HtyR/hbxWGjLgYHJ
	 7qGasenvsjEbm64OHohsoANnnm+LOAfS/9zm2QeHb+4XSSN5YZD7ZgRzus7qO8dtCxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="C/eKaKF0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84D9606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D84D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=C/eKaKF0
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-89d6bd67045so143722b3a.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 12:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796677143; cv=none;
        d=google.com; s=arc-20260327;
        b=XQzmnmwXyjIOtuRd33FOKNsxnEEdCwoPYr8DvncxMnqeZ1CoK3TZg0G90QVlvyo86W
         Pn2YVrt3hW2OLVwmNIIYfcE5fFe1NMTtAj8qhsk5Jrj+JIpOuZ2nQpq8pv+OeBv4WHYU
         q2OYVi0j+yq3XF9G1yGBV65HYNBZzkOKCHaTgfXfF1VxpkiJXG+Y2bD0e3Xcz0XU9/4z
         WS6GSdk/EUG+iXPD7ESF7ejjKLqV32HX6Ic5gyxWPP8/mqCa2ePY+97gTvJclQWjMkew
         pOtjzS0BGWAh+53XWg4broljaBCxII859IucO1kjGupI/Y4zJSL7t4WaYSpxlFUpB6F6
         udVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
        fh=bKakBEzuRcd2yZlHXXbwn/tsx4li20icuGXAaxfY0j8=;
        b=GbyBFcIWxW9cRjFEF564n/b6DtVR0O0jvPubi4vxJXp0pQDIDF5uNTvv+mywuBYoDE
         r7eIqepMxV9Duz89RA9oTfaL3a0Spn3yJW8KhCL5I0XkuUB+tuJ6WYyxDsWNlL2baFI8
         EcUMRDYm4sxsW2hqfAhBinIJidS7C8ReLbgvsNxmyJqDuAwGmN3w+ZmQNhDJg1ofqv6O
         6hbN2Sl0hfgbpzI4fKj5d4MW1SPI1/sp3uU9H32PPF7X5qCpV4NdE0c5rKjKliRB+aKS
         eV9H11jey1+AcJItdEdsygQDuuWS/5nlxF25WuRVipdY/ao/nAvk4I1SKCujfQDYe8Oh
         0VoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796677143; x=1797281943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
        b=C/eKaKF009PYfWgucZM/ZwTZniF5/3UDTCG7jgaKug49ODZQSdFfrfwFjFM+8y0NbB
         XAgQEi6YRMEecQFpMxsuNv1uNAD27WuGboy+fLyhnaxC6CTSt8d3GcVflzdaCF4tcGj0
         TGlmg0U6CSdIgMuoSm0RQiyu2PrNoT6M9C4bJD57zUC7pWuVjKNkKHU2pW5rVUHPjnqD
         Lr8vmDLIPzQvW8zKx4c+VCDPPUXoIwhn0QlnaEWygt/FIquNVpSgYhGXZuvNGEqdUqE2
         vPEE2yWBcl+BjcwZ4zsduQltIz1cII4RFkIQv37Z4V6jlaXnoDu8OOpjYi/+8/b08xFA
         gkkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677143; x=1797281943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
        b=J0k1vvsBhS/4NRJlj8xQ8p2BgJSvdIf6ri7r4nVCjIj3DtCA1lzFFfG/z/VGxUN2F8
         f9A1q9SZECbcH9LDra1Th6EI8MBrC3ZfCoI8YJU7OKucSJOA9JTPFjL6PrXmvGqz4MJO
         8Z1jlQs3fPCkzO61QT4GP3McyW7X6ardm6N6LjzeAkwdVYiv35wBZEI//Cz31Cc5Hfn9
         Uvwn43jveu092UeEb+GCRwPqE7iM29CpsvfyrcCKn8We6x/gVWTwm9B63LzS10vhbVOf
         BGQf98AkPSr/jR0KD/Wtk2QYpzzPQldVAn0/dcAVIwZEKSE8ufMKxtcuilPX5M12QHj3
         l+Pw==
X-Forwarded-Encrypted: i=1; AL+hErHKG2vZMVuHUeqA7abEkACzQRsnNAl/zuGorrWmBlln4CI1YoHq7uU2XUrzwepnAqSy57k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgkMt6Nzl9q0t4A9nYys60eslseoec/cYxiImJVomceA7QiEPV
	fqQaPqgsY4nSXyUYW4jvSLExXTBC/NWvxRJjILchSJrs31xayV9SNGUTvGS9B9191QhGcQcpXen
	P+sUGj7P/njTFCzxeTclBbeU+x18ocYKdNT6H0NzD
X-Gm-Gg: AZFdTZdR4TfgQ4tBpww+fDBFZ2G8IuvslF9LlVejP43+mYx2yKOfVlhdPlsTT6ln5UF
	vKXsRK5P0TvaNgVuakO8KtkJ7t4h32JtfgO38SzTcAtQe/lVrCl+slJZCc4u0uXMnWwwcw6LMK9
	GO5C9zPUV6NXJMpvgAOtwYcLuHZW5+RGBIYKUwSkORYiBcPEyzj1gTb2i+reLjLdy+qNm/VLq9s
	EhNHeL9HEHPTJjswvQjOIpDCzEopJfFi9wbxlO2pH7KNNTYo6RWPLgOxCxT5piul4ppqNbFR4t0
	97gy2BClZpXCmG51l/Cb7wBmdD7RUIqoS4qh7PBs52ll68dxE17KHvGKUbQbcj2fsghrD3RwMt2
	MLdz6FsNm3k83m3IqkKvwibCzRPA9kISeDths2K1PcgR0XcOFowFmC3Oo2m5bv91XyeLd
X-Received: by 2002:a05:6a00:4c13:b0:8c6:37f1:16cb with SMTP id
 d2e1a72fcca58-8e3a07cef35mr411739b3a.47.1796677143116; Mon, 07 Dec 2026
 12:59:03 -0800 (PST)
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
 <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com> <20261205-wimpel-mitmachen-wachsen-c767aabe9f96@brauner>
 <CAHC9VhSzO7e16yPdEVRP20ZcJ08zy9v=YJeV0L5ypT4Hf4On1w@mail.gmail.com> <20261207-vornahm-vorenthalten-schnecken-a2527081eb13@brauner>
In-Reply-To: <20261207-vornahm-vorenthalten-schnecken-a2527081eb13@brauner>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 7 Dec 2026 15:58:51 -0500
X-Gm-Features: Aa3M54pV3H5V0NEvtzLfwkWlIWSsr14EgGz2wLOxpw6LEHhmQDN6b_XEeNHOFQ8
Message-ID: <CAHC9VhTQmHQ7jaEKzaUG5fAeQNQZaqsxjt=A7OcVUXNqw7enKg@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Christian Brauner <brauner@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	luca.boccassi@gmail.com, andrii@kernel.org, bpf@vger.kernel.org, 
	casey@schaufler-ca.com, daniel@iogearbox.net, eddyz87@gmail.com, 
	gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:21=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
> On Sun, Dec 06, 2026 at 09:28:57AM -0500, Paul Moore wrote:
> > On Sat, Dec 5, 2026 at 6:42=E2=80=AFPM Christian Brauner <brauner@kerne=
l.org> wrote:
> > > On Sat, Dec 05, 2026 at 01:21:47AM +0000, Alexei Starovoitov wrote:
> > > > On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
> > > > > What has been changed then ?  Any context ?
> > >
> > > What I objected to last year was that
> > >
> > > a) only having lsm support wasn't good enough. We also needed to be a=
ble
> > >    to turn this off completely without it.
> > > b) fds cannot magically disappear or the fd list cut short as this
> > >    messes up the order. With -EBADF in the slot, an opt-in and a flag
> > >    the order is fine and it's transparent.
> > >
> > > > bpf lsm can do a part of this filtering already:
> > > >
> > > >   hook                 runs in  socket types      limit
> > > >   -------------------  -------  ----------------  -----------------=
-------
> > > >   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of th=
e skb
> > > >   file_receive         recvmsg  all               final fput() in r=
eceiver
> > > >
> > > > unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> > > > So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> > > > unix_stream_sendmsg() has no such hook.
> > >
> > > We woulde us it in at a bunch of cases. Two immediate ones that we
> > > already tried writing:
> > >
> > > (1) System services that have to accept fds from unprivileged peers
> > >     but must never end up holding certain types of files. FUSE files =
are
> > >     an obvious example but there's an a lot more.
> > >
> > >     SO_PASSRIGHTS doesn't help because we need ot receive some fds.
> > >     Filtering in recvmsg() doesn't help either because by then the
> > >     receiver may hold the last reference and has to put it.
> > >
> > > (2) Request filtering. A service is sent sockets or pidfds with xattr=
s
> > >     set on them and wants to reject the ones for requests it doesn't
> > >     want to handle based on those xattrs (they can be read locklessly=
).
> > >
> > > sk_filter() is a good place:
> > >
> > > * we're in the sender's context
> > > * we know the receiver
> > > * the files haven't been queued yet
> > >
> > > The crucial part for is that a file we reject is dropped right there =
and
> > > never makes it to the receiver otherwise the receiver will be
> > > responsible for cleaning it up which can be abused for a targeted DOS=
.
> > >
> > > So file_receive() doesn't work for this. socket_sock_rcv_skb throws o=
ut
> > > the whole skb so it doesn't work either. We need to be able to filter
> > > for fds we expect and want.
> > >
> > > The receive side has most of the pieces already since we did a lot of
> > > work in that area in 2025. Ever since SO_RIGHTS_NOTRUNC a file that a=
n
> > > LSM denies in recvmsg() keeps its slot and gets the errno instead of
> > > truncating the array naturally preserving the order and thus allowing
> > > very targeted drops while leaving the array itself alone.
> > >
> > > So what we need is:
> > >
> > > * a per-file verdict in sendmsg() for all socket types, after
> > >   unix_scm_to_skb() and before scm_stat_add():
> > >   - unix_dgram_sendmsg() next to sk_filter()
> > >   - unix_stream_sendmsg() and queue_oob() for the skb carrying the fd=
s
> > >
> > > * the file needs to be dropped right in sendmsg(). It can never show =
up
> > >   in the receive queue, the inflight accounting of the gc graph
> > >
> > > * recvmsg() puts -EBADF into the dropped slots and raises a new MSG_*
> > >   flag so the receiver knows fds were dropped. It can't be MSG_CTRUNC=
 as
> > >   that will result in an abort in userspace.
> > >
> > > * receivers without SO_RIGHTS_NOTRUNC don't expect holes, so for them=
 a
> > >   drop fails sendmsg() with EPERM like SO_PASSRIGHTS does
> > >
> > > Given that last time there was opposition to the idea of letting lsms
> > > modify data there's no need to pursue an lsm implementation.
> >
> > While removing a portion of the data passed, e.g. dropping a passed
> > file descriptor, isn't something we want to support in the LSM layer,
> > but reassigning a file descriptor to a null/dummy/EBADF/etc. file
> > based on a security configuration is reasonable for a LSM and
> > something at least two of the LSMs do today; albeit not quite as
> > needed/described above, but I see no reason why that couldn't be
> > added.
>
> Silently dup()ing the file descriptor to /dev/null like selinux does
> during exec is not enough and it's also a cause for subtle data bugs.
> The reason selinux can't do this during exec is that it is not ok to
> just silently lose a file descriptor so dup()-ing to /dev/null is the
> best shot.
>
> For SCM_RIGHTS it is the correct behavior though because the caller can
> learn at _receive time_ what fds were dropped. It must inspect the
> array. After exec you cannot require a task to re-evaluate it's
> non-cloexec file descriptors.
>
> So for SCM_RIGHTS dup()-ing the fd to something else is worse because
> instead of the other side immediately realizing that a file descriptor
> didn't get sent it will end up using a file descriptor that is a sink
> potentially dumping a bunch of important data into /dev/null without
> ever realizing that.
>
> So we want to keep the array in tact, inform the other side that fds
> were dropped and raising -EBADF in the position in the array. If that's
> acceptable that's great, if not then that's also ok and then we can
> proceed with a bpf only solution.

I only mentioned the existing AppArmor and SELinux fd dup'ing to show
that there is precedent for the LSM manipulating the file descriptors.
As I mentioned, the existing manipulation isn't quite the same as what
you are describing here, but I still believe there is broad precedent,
and I don't have a problem supporting that in the LSM.

As far as the SCM_RIGHTS fd passing access control is concerned, from
a LSM perspective it would be preferable if the -EBADF fd substitution
was done in the socket/SCM code based on a decision made in the LSM
hook as opposed to the individual LSM hook callbacks being responsible
for the substitution.  Not only does this ensure a consistent behavior
for blocking the passing of SCM_RIGHTS fds, it also opens the door to
granting visibility of the SCM_RIGHTS fds to all the enabled LSMs who
want it (of course this would require the hook to behave slightly
differently than the typical fail-fast behavior seen in most hooks).

However, if there is no general agreement on how to handle the
rejection of a SCM_RIGHTS fd, e.g. -EBADF, then we would have to move
that code into the LSMs.  I tend to believe that would not be the best
approach, but in this particular case it isn't something I feel strong
enough about to raise an objection.

--=20
paul-moore.com
