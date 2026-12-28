Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443720;
	b=BFHHKZaY43LVOHD72cBcVorVyPslqZt/i7HSuHwp5eEA/MsUDqG5ODS62ZS++itwmQS/
	 boH2Kqj09+aAIMvFngi9L7bUofvzkFd3hR3YiUP3q887MW+udkMbl9dVK2SPuuadzZfT4
	 ySTKzoeweTtqm4UrzTtED13RvA1xOrjdKHyO8EjYy5IgMOlQsrGV+TrflWJxUySt/lGjr
	 8sCIe6tfjrlNbh/0mS/zzP2INhNk8OVMMtaJCqWELt8DNR6uqLYCbo0TH7ZukBC9OnFvV
	 660zL3G9n7mo+vM30TWbzEmMkUNwRDd1ih2KEuTUtrrkblXyh9vPgZNH1uuWWoySL1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
	b=GOb04YAWYKFGGt3HgkXNAai9QvCASg4ZuQ8g7LBdUyJr1D0K0MeNzcUuzyqud2pm3Mr6
	 PJfumV2zGF2G7D+68Z+b0EaXn6J81/RDOrx4RiIWmM5ID9ruxrn+H4mX24zePwfBJYKWO
	 I+7cWNKb4/S3JshQ1BT5ylGZ6/4x56nV8CtTQnK846Ftnt6SM0kU3shMExOMgikyKMgj3
	 ZpPS/u5qupQ5M08vMbslvUgLMcQs9oeQLBRrsSZriKsw3aEf3zW9PQUnpgi7Yr97VhhGC
	 BIrZ3zSeiDkvoZVhNioBdyNFr/Hn2VOC5d8HbfmampjE6UqHao1IPmk4QDjwgl5qKMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK4F2d2A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F347606A683
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 07:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F347606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK4F2d2A
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b90daf44d5so46758167b3.2
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 23:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798443718; cv=none;
        d=google.com; s=arc-20260327;
        b=GJvbEcMCMoZtIdyhoJWTW6SLrC7XjOXcGO8EevWDs6PjRGEF8F6cgAgk3eUVqPUf+A
         xsBOXV1kuPiepwN75pmM947M9ebQUiIQLqbcu4LkzeNao5xoQ2v325AWDOqfgkzImBV2
         7puClR4dega5VDn7mYk6uWVNRdTniTGLlJMhNcyG5lmEqDwkOT2FbSs5bHW8pj/+9Uhh
         bIiO457ywDvs4j7IVOGFJSojWtZwhJN6BUfgtEgLcoBbNyNN8r4MonE/RQUXulBU89vR
         j91d8MXBi+Ot1aGw9VXScUuMkC5URn3rjhU4UBdEyFbadsURidOeeV09APoe8VDfxPbB
         weCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        fh=XZZgosaRN+gx2xgwQi1vcfm/wTB42Y/NDTz6Ql3GhL8=;
        b=PwZul9nIpOQlUDtY0FzEtRRqQaDg9fEisBPvzAks12qw4eZgWNhWwzV9e9wE1qLXEC
         PaE5Jde76l8ZTGf8+t8YqJ5GXVe4mFQSfKsZqgz0fyHS/FaO9DwoBbO2ZD7lRZsgkWMl
         YEIQcsvm/oa+ntbWm7dRIPAfxSZbNWH/LRa6wbsrya7zO+oa5yH15Z5+NldQ0z8iBcLS
         OqvqdQm4L86VtHArgtF/VR+1pnBOEk5HctUv+jYs/GzQ4IDMpg82okkh1675CuMgQ2G6
         eCREmlCbjRLz4jHv3z7SeYTHZMivFtc1WcMQdOKtObaUXd8YmLllZmH7smHt0OGr0z1R
         tm+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443718; x=1799048518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        b=zK4F2d2ATUejK9mQDIjHhrfLhkK6lv35WEb+FixNz1YRIBEHrx9cfrUBMiMysPvwsm
         wGmUYw9eLCgItghLYUWEjGs3efpWCb0dE8EI3ZYyDko25KusmIVfomWZZRhwT+ZMsbsc
         /Xu8xldvM7ZD8jZsLvFpsZ9RQm8SeM1122iwVyfTm9gQtvi7SymjG0PurKQRBlIltYkr
         xtXbV4i1PhgMuBl35Dm6D87drXNCQHt67wy3nidq1713Xm9QH5820a85M+0d2JHPJif9
         CMoT0zEcJ/Whtod/gBy5S3KrDincUL/gH2riESOo3nTsUJWC8fZ5vqYYWtUV0K+mDLxG
         sBrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443718; x=1799048518;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        b=mFDSZ6Lkn+2J5sbhsd47JZyWiMBCxSFWa2X9WBRO4CC3dsp3auDTKCXo2M2k5IRZ+E
         qYs7EAmUxD3D1YFiPN1pM55/hA0IMFGAv3/F1DWWfXLtjOZQRoODv2OPdX0zmeAe52P9
         pUKVXt58EuNU/GvH8MzaB1dJQWHUuaF0vxvjwsO7IJ8Rx/lkF9Kj64nCqoKjgXqi+W1Z
         /G2D7d7bzLBvyR96RIgaPwf1j8so9Hv+6Nh1jjI82tyUqwW1kgRVTcm2G5NH8B7q3r7H
         zP+CeBdkuUNTSG0Rt0hsgRpBr7F5Omxxwbk2q4yZwEBmfMNFz3GpxILMGY7oCHZwmxBu
         oz3w==
X-Forwarded-Encrypted: i=1; AL+hErFpZ7dcVvapWAHvSojlVLL7tA+/PQ5yqoAkiF8hRAaZhbyRBIou0aWTQVUt0TKBCWj3bAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFOAmii14xAZpFwi2C1TbxfIu4H1xYm2NUyZ4DLCGQCgyrkrDD
	yow4hEjvYnTZQyFYgFAOLvDQNnbitTHPiMIZmAWHDCrb+QGnJ5ZoMwZRq7bfO+lpFG8q+qiy7xC
	Wnx9W7jaR5PjwHsg86fLqTVXe2+T1WVg=
X-Gm-Gg: AZFdTZfaHbitUlkgvPEYv/xX9VIJDFm9vOOISK/V9aBC/7ACRti/ghydQ64td+LNlOl
	mEwMZYQgGFrBa1nnftkU8fZ3LSgeeqZSF+oeXyDzqRYFhcS6WK9auOmkMWAtqotLFtFvH8JjnkI
	DYA2S+rujerTA//0TYrfCjmIrSeSIWMcS53FLEAco8yRDhCpe0+I45RpooSFJAYG8eiiv9vhn2A
	161Pl2zJCE/9/Ng2LSGMzfvjN7hQYtjK8+5moNhf3t1Yae9W5ZlCSvi5EYz+PVHAsFAoAm5DFBH
	vi7tNz/xyfKGoAhH+k4BEcmdSQ0RlBqSnlX7HiElvqBY1ztzQ+Z19w2M5AWuE/r2/A47Fwq4Snm
	6GPegCIStGpFMIdgbY3TdUf61m9r5ehF1PDZXy2JFALD9BGQrUIqtmxz2O8VFyXeVQQTSoI9Yog
	6x53V8ZPZaa2bRves=
X-Received: by 2002:a05:690c:d91:b0:8b9:4207:c0b7 with SMTP id
 00721157ae682-8b94207ceabmr27359367b3.62.1798443717992; Sun, 27 Dec 2026
 23:41:57 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227092827.19088-2-bestswngs@gmail.com> <20261227103423.GA3890513@shredder>
In-Reply-To: <20261227103423.GA3890513@shredder>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 28 Dec 2026 15:41:21 +0800
X-Gm-Features: Aa3M54qaJR3rSeMER9qdqiXiD3qBjc7YDLpbeEKrogVk94OL9TVLihRlonqcDzI
Message-ID: <CANgPUi3aot=Y6=BaWFQsSBtHGy1QCMsdL=2FSf-paGGBH2Q2ww@mail.gmail.com>
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: Ido Schimmel <idosch@nvidia.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	bpf@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 6:34=E2=80=AFPM Ido Schimmel <idosch@nvidia.com> wr=
ote:
>
> On Sun, Dec 27, 2026 at 01:28:28AM -0800, Weiming Shi wrote:
>
> [...]
>
> > Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
> > NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
> > encryption encapsulation while rejecting excessive reservations at
> > device creation. Found with LLM-assisted review, reproduced on an
> > unmodified kernel in QEMU, and tested against netkit headroom/tailroom
> > reproducers and tools/testing/selftests/net selftests.
> >
> > Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}r=
oom")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Ido Schimmel <idosch@nvidia.com>
>
> FTR, I suggested adding the limit. Whether 1KB is OK is up to Nik /
> Daniel. FWIW, it makes sense to me.
>
> > Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Thanks for the suggestion and for reviewing the patch. I'll wait for Nikola=
y and
Daniel to weigh in on whether 1 KB is an appropriate limit.

Best,
Weiming Shi
