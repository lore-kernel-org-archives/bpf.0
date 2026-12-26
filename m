Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798314870;
	b=l/98rCRk7T804W3Yn3cdeFp3uTg19DFC0ILKLwond1oDBHiNrWYJnwtBiOwVJ4488pLi
	 o7QDdJBx3kelReLIIrNji4hOAybzuIIokWuxI6NaJBDHg2KBAKhkc00OKvCnxiahD2UXF
	 LGGeAkS2T/uoo/VuNLJgN8zr1uAJytCCoiJLrS6TnUH2KqW8Q7p9n1EVO40wENcg+qL0H
	 eGPgXS0P0EMJObtG52b+4ypbwGgyDw1vEvW9453uh7B6/RRezhlhnp5tBJLtpjpWFKknj
	 bmIV2Fy9xi41fWsSEaZ/dcVPIXuzIULB0TVjcu95ldMhDv6s67VrCyuJHq70yfdCR/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
	b=b5PW5V/XJXaTyHl9rn+JN9bX7fVLtIfWSVCJ0bB+O7z51bBwJ44iHdqwktXFHlZklava
	 JJ92pYAJokhFVicNqyslnzxD8DDmdmuSZvDJ1ac7bRpA2EwrKpJk03rjfBrF9OzA6fNNQ
	 ItKefxCodSE3s8FTMjyXgCdkNpleLwUh6bFwVi3yJbajSsXwJ3iDlPTwQO9ur9eRJZD62
	 fbanvS9aqgLZjdVvVmCFcAYdD/GlSDRIQHoYnqbekFej0Z9vNlusQTZcluPJuptw8445S
	 ynPNv0e0wo3yGaZtPukN/YIOzdW6Q0jXFRTWJ9Gt7qZf5fdg9XdtJzd7dP9ZABI8oug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mKFXsw3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DAA606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 19:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mKFXsw3W
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbac6d6ebso272705e9.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 11:54:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798314868; cv=none;
        d=google.com; s=arc-20260327;
        b=A7TKKrKaKvAnmT9rG1fpEi0g5VzfHmoPs/I+vuh6OaW4cmrVGNJJfFFGcfMnK9yXOf
         TeIDSbVnRiPGMwdOF1CEka/y+30gYa9WoXhL5NLZ1yrak3TL3yN6sQLo6RAR7BwL1/ZQ
         ap/6mQ7cFRIYjR0UWy3GgiIP6MlCYSWztDIP7zZEZWet3izhCEBiN1stDEUIHtE3szll
         IL/6K7VSMe7ViEJawNqsswlDfiS/6mYlafPObx55drdyWaJwf6JWj1HwC+xpuFXxuehK
         JtmdZn6Y6bXdTZpF9rcRPo5GkqvrGo+yE48FplFraL+i4VHiV9OuNipWqVjrkj8Ig839
         cpdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
        fh=0sFLOF7RnBHN+I8wjlugimz9E6RQ4/W/aQ9lM/f+k7I=;
        b=rGD4Va6yFgKpSpEYm4tFAIf2wcMxF/SwHXleiMN/7HElRiF4AyorWSLUNbOBsPGf6o
         uZP7TfBeJJqU/Gc7ynZ/ay1yUTTU+auXJkcHFf/JevJY391e+ryYGF+kwgAqcZZHNK9P
         bsKuulDxUAAa1CtQqJXfdbCf9+jpqIAT+FF7hYHqnyzr1yScqinVpgQ8q47Mt3CjhLAu
         WzEJSOWX23PK+/ya2HGQxnRFy04SJ58xCI20RyjZf5qv7l0mvH1IVwsqyZpy5O6PWj7C
         aZs6qQmYeSwr9a8VJleqq8Mf8+azZCrTkMpvQALAo1l7xrm0aLBRcaqM9XeImx22AbBc
         ZWPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798314868; x=1798919668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
        b=mKFXsw3W+8TbySDl8krqjI3Nf+MgXxZDHyACNLYfNVJIY5S5UDN4gW+mJaJZ2F7/Pu
         vfazfRjWqCrVqdav0QO8L/Sfycqh46A6temPoqRhOqDWPAs4TEpabgwEuqVNiPq3lnqI
         iZi4t2gR01QM3OwKWmkllfdr79FHFZg13MUHU1ow6kmcd9diwTTZ3zMqxta/KKJuudQL
         U6yUCnTSqmIhnuhpu+drv1t+Bp+WGpVZfN6Sctmw8q+xVCkBSBsx5YCU9FCDAX6myrY8
         RPyIuAt3ip3MAWJ2LB83HBHjsHLS/Z7nnffv6sOF+Zd1YaA+7ZU3TRQpvGzFkXHWcR+o
         3oMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798314868; x=1798919668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
        b=CQLS80HMEXWImXAF7SeD7YtJNwMaSdnB12TcjSxaaRBVxNDuF293htRDQIWAu1lTRi
         daakljHpSVc3TeC/E4sR1xJOgFTKfd2k99sxHjn+lyv8apAPYImlAFXo7oNxvsbTkW7Q
         3s4L/I8YLmbntdX0yjNNELAjHUbof2KinT8GUiU9JLtxto1dWJOjbA1nS7JWjeV9ruQ/
         MTiFGnPXZ1dGWQ5zFsMoQzotEJ/j8xF9ErlsiTxd2iTESWJhWV78u438tQ3V8DKdmlef
         My2mLe9uzDjAm7msbh+ltWbZFQUiQpoK6ApSiH2OwbsMVkxvwl9kmFmeolM7YgKQ1RK4
         tdJg==
X-Forwarded-Encrypted: i=1; AL+hErFQlzpdASuGamZlmdO1ojHwGcwqz3KFFQnShcKjBQ9KGt9kd1iO+wG8IXqU1tGvrM6CnBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDQ8sN5Hl2ZAaG+dF2W5imeCzwl79htqudfi/VeK6ul0gZsvmU
	wi1tvE5baCm2GSNqP3F3LttDG9Y2wBN3TUG8e/cZLo1N1uD21BCGW/1wSPT8muRTI2Ub1kpS4EC
	p3gZOJWnskL4g5gwbzck5RWaM2tRUmguiJSED6wAF
X-Gm-Gg: AZFdTZcTSZTlonEsIWgyOL95ns+QsQ6j6qFw0wpfr3umvwq5p6XPBR9e4M9QrinYzw2
	FVDkcRSozvdUnNaLAF8i6oAkRRCJNhFtPHfetXkrzIDUFAPu2jH/UpEJ9bUCqtG/1ArpkyDk8T0
	Q9l+u93QDVSXsxx0QqJl4TaEEQbpT473dVPQlznWry6Kct5PC4Yxz1knjKV0Fh90KRJCxpxmxAO
	8ah5vj8CprWDQkcTOU3JcG/MUmU7oNiKQ+qJUxNsXd0Wz2PPk8DzfhvY8sWkLCAWTnUwBgJxP4l
	kKD2P8DYzLqJfXRE2uJq9cGGEZMwT8RzAR5O1AqoWpcqFjSdcE+8Hh2jbS35Bh9WSqi/eCtQkrp
	gyDOu0T+CnmO9oe6+n5mvAQgJC151rzeEQUfM8OLDFxa9WfI/dR4sVVLYe/2d9Lvdu3FsGA9d+O
	XB1RRvrMdL0BQTgg==
X-Received: by 2002:a05:600c:848e:b0:4bd:cb68:e1fe with SMTP id
 5b1f17b1804b1-4bdcdf7633emr3318225e9.12.1798314867567; Sat, 26 Dec 2026
 11:54:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226191906.37326-1-aaron.ilift@gmail.com> <20261226191906.37326-3-aaron.ilift@gmail.com>
In-Reply-To: <20261226191906.37326-3-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 11:54:14 -0800
X-Gm-Features: Aa3M54qeNjbKME7iR0XADQKf2auhfSn_bgdHTJJjiL5nBXX4q9rshjw7I7wE06s
Message-ID: <CABdmKX3jzS8Pi=WYmiJTG+jKoSzEPw9P=9qfu_DuAuGCu1Jb5w@mail.gmail.com>
Subject: Re: [PATCH bpf v2 2/2] selftests/bpf: Test a retry in the dmabuf iterator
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

On Sat, Dec 26, 2026 at 11:19=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com=
> wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> Ask for one retry of the first buffer, read to the end and check that the
> program ran for all test buffers. Then check that the next read() doesn't
> run it again. Without the fix, the iterator starts over from the first
> buffer:
>
>   subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
>       runs after the end: actual 5 !=3D expected 3
>   #135/5   dmabuf_iter/retry:FAIL
>
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
