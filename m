Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871928;
	b=aE35TJKaIqvtJpM+o5nOn0+ptVQsfZ/yXv8vbEUD8MAgHcF/4/6ioCUoEO55Mir4AlQP
	 VZa3dEjLezYx/MLaNMySjHBDKEUQAIJKaurFxsU3wczNvWH0U5P4uHKihFhl+QpAWr1Xj
	 LaYZemZ8XH6qgFNmOw0K8S7RthVf2cU18xZvroISMONbr+2X0YfEbzXOZg0dU8yPZ3XSs
	 uJGSJJ4jqGf1blDAUiwd4veyunxWA9OiYuYo1OMLVqOUo9luhv48mw+wiT/jRRKcTex5H
	 W63RY3wXu8ECgg17dMu06KanWuMSRa/TBB9hq8IV+htLJlxqjFbqiXNs6Bp6B+KvCDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
	b=GgDEFUfYZi/sl+75eQnCDSyZyLF2YU6gyIj+mkZsbnt3d/h8SsU0d7Qx2mV2oUP/Kr5W
	 TJoEcNfkucEoAGX6fkd+4EKCv6aTfAr83Jn55NGapM0sAAKmLOFaQpRJI0rGxl4dlXms5
	 TqLEBzyMsDcMU3fs0C1C6qAxbYYi0Nfd8eqvYBNpNkdox+QdOP+emotbgwYw+4UgHIf3v
	 SlmDqhxPvLjR3ugCm2TsCPDU4nIn9quwYQU6oXipDAzsOakWr7rmrvyBHRzyOOXkDQm22
	 07w0dUgAFODpGB+Y6g4wF+kbsCr5PIZmbUOTbKMHRzSqoOg7Fp9bSVWatgDKwwLlGcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+lQZSe8;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26290606A323
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26290606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+lQZSe8
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02ee04378so1490475ad.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 19:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871927; x=1797476727; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
        b=e+lQZSe8h6a1Xvm+cJTKoH9TgluXQfwr9bzfLj0DEo4OLwAJ1VLFfF724GVEcP+9v4
         sKNI6/Ps6mKN1RGPqu5q5qpkGuoQFk11Wy1QentFywlIraAGIep17uImqva8iGsKEne8
         5Wm65N6+SqOz5dsdGzkpYwK7l2zu9MTDxRCvqkL11+dYpHIrH3aXq/SMBw6oTeJXCmaj
         +6T6/OwvXYw5sINPaCWnZQmsaJJoZt5YvU6bmVPcQgiStdhmhate6BbBI0q1kTuxnl7I
         tOsEDcriwRmPjC5mp4vOIo8vBfVvQpGMAPp/ZRoC3eIyeqQUKmZ3VE7Qn1li0dd9l8dD
         JDhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871927; x=1797476727;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
        b=Ua7AZhUZx4WHAds/KcZI1aYhh3ratYnCCMYndK8KlmNtj5lCHj/Vx8thX1tyk9UfqP
         +gA6TwEt+kEA2gI8I2af1qgO4Ha8VqOwYUhHW2Ndztepzrv2Ut+R1Eja5UDcZUSwy4t3
         eGpQ02Y4qffxb1bTTeb8N32/ziR1XRpOmaBMHzYqOtVY94zUP/1Lo8HMJSAbDAp8bfHL
         iwMSOthpkrK3ArdF99uY4pJPUKztJpuX+UQ+2EERLAO2mDRO9+Za4Puc6v7vciylfXKP
         AF8l4bdI95fyZDsKqKxrY+vdUPmuo6rcOdKuVd9fFWA5GC4phX+mXVxpsWH7xJ75/PPj
         hO4g==
X-Forwarded-Encrypted: i=1; AL+hErGLnXLu6TR5WfVkrf+LROi3olRM7OFoPI1HBSjlvhAe3EPhXky+Iq1qlnq8JbsCUbxhLak=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDBxTAJ0mo+nmD8M6F5lBoNrsOMd7OraquZlDDxXZ8au093muk
	5RgWGfcA0nlsagObPi/21100lzYnGHJ852+C4h9obp3VSiYUxXIYQb3H
X-Gm-Gg: AZFdTZfs3KqycbJR+3+3yI4TXe4NeuQofP2SWs/mj5iBE3qmsBRSRvJpU81dG8sUVJc
	Ikfaj+0rZg3KZ3jwKRU4ZvFao07aYYk4VSPgrtCctObfhnu6zkk8xAQJI6ANOLH5SKCVVMwfSyy
	lucdRqhWoaR8QNdm78hdjspN0DuC2EUx5xCNxJMTehrui6yoVlCT9x7jUgCEs8HV1aazvKa/esQ
	J9K48CxTi6tfqVOeabWtEzXlzmjHAnCc+fg45nYyoc5yTm7RThn73KcpGBU1ceHiblytrB5H38s
	rHgxuNf6LoJqTBofe8lANR8mnpfd9uxMMz5dOGN8IcUhrMxF7GPo5leaX+dq+eC1MqXCXgLm5ty
	JOo4SBx2S56u6dDbZdqkaRn7631BfyPo4LGE5uI0++a03Kxjcm5EohOEFUJldQfXpoJGUM0O3L1
	07weHb63c+wTuw5I+LCesQ2AejeC8NRCTWDm/dRQjOOntH9xkXCnNf6ux8pJuyCrIO933xT+PpS
	sG8Q+G+NNIxFNnMPB6WH08wk/RaFqECV3zNV50vWAe3Nc/2lgzAg84/OkCCg4KxRmcFW1XCxzMf
	iS8hsSoUnEYGTzJ6ki60LFnIjHGgUtGPPLxmAvEuh3SDGBfzfK6A5y5obLVxStHgLwHyv/+dC9A
	t6ZmQZmFXxa9fS/kqzxZZky59TBpg3SKMtg==
X-Received: by 2002:a17:903:190d:b0:2ed:ebc:460f with SMTP id d9443c01a7336-2f42c42ad0emr54399495ad.33.1796871927337;
        Wed, 09 Dec 2026 19:05:27 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c555bsm28371365ad.28.2026.12.09.19.05.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 19:05:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 03:05:26 +0000
Message-Id: <DNGPXR3AYFTK.2L9X9P3QCSQC7@gmail.com>
Subject: Re: [PATCH bpf-next v4 0/7] bpf, fork: fix use-after-frees on task
 pointers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, "Rik van Riel"
 <riel@surriel.com>, <amd-gfx@lists.freedesktop.org>,
 <akpm@linux-foundation.org>, <peterz@infradead.org>, <mingo@redhat.com>,
 <kees@kernel.org>, <tj@kernel.org>, <bsingharora@gmail.com>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <yonghong.song@linux.dev>,
 <martin.lau@linux.dev>, <song@kernel.org>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <jason.wessel@windriver.com>, <danielt@kernel.org>,
 <dianders@chromium.org>, <kgdb-bugreport@lists.sourceforge.net>,
 <sched-ext@lists.linux.dev>, <linux-mm@kvack.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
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

On Tue, Dec 08, 2026 at 01:27 PM Chris Mason <mason@kernel.org> wrote:
> - Patch 1: BPF thread walks.
> - Patch 2: idle tasks, which never get a new parent.
> - Patches 3-5: taskstats, amdkfd and kdb.  Patch 4 isn't tested on hardware.
> - Patch 6: bpf_task_real_parent().  For idle tasks, it needs patch 2.
> - Patch 7: a selftest for patch 6.

Applied patches 1, 6 and 7 to bpf-next.
No idea who can land the rest.

