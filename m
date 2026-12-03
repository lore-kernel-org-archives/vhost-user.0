Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796311187;
	b=F/IwZBkDxK6qf2xBjHKsWnPTlw9+P4oopIIFSOG3LusQlgZuu61simsPJyp1qFOWAVf8
	 duUM6oqGfAIro0S+n1NGP/EtVTIVE8Ix2YBcBQboTKUvuZFH6DOxLrnOxGbkrwEF21dHW
	 LjkcALCJQAgk5/AObFFXvdSDZXN2p6RTMsuXbR8lfSuy4m0LtwQsyQxBNOwizield8MWp
	 SPqRzRBmWNP9nYuD/15mq+zdLqlwVbYFmcir8RGZvW9Esh1y3uWDp5TOSI3xaJM108E0a
	 C8baFPL0g0XVqttfITTN+00FsPgkPIMi5gbpXne7dYrYLjKtOdcoeBpbMKjgO6snUCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9GQS+WamD6ucfcmijvOqQbTLjghcJYH+quS+9h4rhyo=;
	b=Z2s86thPEdEOSE4/xNWR/A6li/rOYHJSs4k8ImFeK/jSkNDposP1rBm1nwrzlfB+Flct
	 cJI+MNYNVr513mcIy4DsgflfYYwMoMyhoJPXHYCeevLxUXpZIdU2TKxoEZ588U9FiNiAZ
	 WGckYvEyLNkR1jVEWaz8hZi0Wz2DbcfzAJX/iiloa03uHS1uIlj4nUOyNqP+EDCC+dNyP
	 fQrTzSR6auUYtrT7rRzSD1L32mJRaN45D6O9AyLdMiS6XZEHf2y/x9I5Gg8oWQGNgbp/9
	 jf3p8iGe66SiCw2H09Uz8AtgRONKfPqm64KCvOD9k6c2tZLcT5F1euQadUPwpBlA85A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OC7ZUiTH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218E1606A322
	for <vhost-user@lists.linux.dev>; Thu,  3 Dec 2026 15:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 218E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OC7ZUiTH
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so6456147241.0
        for <vhost-user@lists.linux.dev>; Thu, 03 Dec 2026 07:19:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796311186; cv=none;
        d=google.com; s=arc-20260327;
        b=KzSLX2kuy/LCfg4gp5kKF+U0ymZ43CT4/lo0t9f6jzNjja2dROU06VjHmqE1kTOChS
         vVdf9SzF9+AVXxrfpJqmyMynYaQdv1qCvU5IqBYEfk2PlmQ7ScNk/ft6ZUU7TsBOENG3
         1DVrpHnzK6DNrlSW5VgqfeznfsW8b5tbdYLQgdIbSVJ4OiX0S/VQ/Xs16vu1gJsG5LdX
         RXXhZiDSxIZmkBlTx1q0Ebq8qj8Hck7q7TO/WIcc0QWpR9+3yCwYLVK1u97zZeza/NN3
         Y6NNzjajWU3w+17RM0Anxe0qY7dA1BrXK8058OVioat05KmEHDcoxjB+xzOYAog64+pn
         vWQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9GQS+WamD6ucfcmijvOqQbTLjghcJYH+quS+9h4rhyo=;
        fh=KbU9b9v8C30GGUprdt1AccbffI+O7RuJgtgRACpDFA8=;
        b=l4f3c+DC4PZMhbQHmf6Iy2roaJ6ENToMhnKN1Kg8AvL+Zy/NpiFxVX8RW4cZuGvV4B
         mh1zOpP2UNT9bv/xkeS6i/olkYysVkWRmtMIt5FxAEZ2uc5fhIGNkekK3EZKDkqxRA2d
         +EaO1XfmAZ+saQdVk7nVumI8bO5BUUIAiHCPRDz4z97OhfXY/1Ejs2Q3IF2BnYcfbQv2
         uwFa4WR7fEfHw/Vq4EYFZLYZAgvvszmAPiiTOHZtCYQumDZe3yhcII70ahpxglxTkpPI
         mTeh0194TWXE589NG0q1nloemUCKfAfafYGOORAXmDLYG+2AcEzLa3pjzqz4iYdlU/9i
         IcoA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796311186; x=1796915986; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9GQS+WamD6ucfcmijvOqQbTLjghcJYH+quS+9h4rhyo=;
        b=OC7ZUiTHqRF0SiLKLmGHwQHNW/ATBGuzmFkU+7sCARibvsfWdtwZsRFBQeyK4tXIN0
         V98C5gXuXxJywd6T7dlc8lcB+vSkDhFrxOtvf/xJM++FdsC+OukBU7cMeus/G+hEDY8S
         l530AyPtwEoqu6ykLsmNMUrPpoGoX71A4SnaTTEXry/O1wWPttEJxTgqGmJDGyG1hbwk
         oHh72tuJijeRSsOx+cqCLonbxKhGHgT8PIfoVFxkAs088LAA8eCLiwcv0m8MaGS7pBEq
         795YWF61QMiEBRxB2OiNCojCH880QMpyitRlqOcUxSzwwL7P8bUBvOf59P1ABGQs2NC0
         MwPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311186; x=1796915986;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GQS+WamD6ucfcmijvOqQbTLjghcJYH+quS+9h4rhyo=;
        b=q4sFJLx5/MtlTDHX31VbgXxHfm2w4jxW+ewuhNXtVhF+g/iPGqAycajL1t/vpNEdcZ
         FdzjcvlUSw7vr/Ivxf86TTuteYc/iPbpyPMqqQx5G7gmMbhtQoDmQGJUuN53092p3aOb
         TJSo2Rp/Rt9M8ZzP64tVrim2rVPYIGgG9XTgn5a5yfhhbk8Ib7yhil9vQSfCTxDtcRQm
         j20DgJxS+Kl/ansxHJnqa5s8dCrKTW8hagB90mRwPEYg4knjCb+BOShLoUaL5OcP4AuT
         TsGnqbSkwyGFYe84vkdkSu3kDr9yDy2FJ1v5TsdfmIuXrkQlrXapy7pTd/pduW0/rjvk
         b07A==
X-Forwarded-Encrypted: i=1; AL+hErEBzAbQJ/tnXy2AH8A1e3MX8nbhs0bQ1NHtEdYacZIh6qhK1+yFGTbzlehPkLAo88/CkMVrnefCJEZg@lists.linux.dev
X-Gm-Message-State: APuU4Z9rhSfhtdCy0bkDxZDUPSd8EdHL+6CG4FU47AIprsurW/XHv4sw
	nKwYZatosqO2FGBVNmrbIJYtgJN6qBdKPXSdRQI+b9whvseKhcYL3Nw3zOGjib3CE8Jb+rv72sZ
	Dd+WhfATvME9sJ1vKItlyIrqg/NYzJbdPYBNtclRi
X-Gm-Gg: AZFdTZdmS3q7FBiXl5398JPkVCgK0S9pNq+EsyH3xbaJqldsJ7rnglPjrgb07fAjqZ1
	8Qi/2EG4V0WZFM93rcPD9EWT44mcPfh+929z+SnrNFm8lqZZ0bbBECFU5wqcSkiDa7ziuzY4ld5
	c1ecx0qMgKfFiNvV+MLifZlKARXK/SNtZXHNnh2GZqd1I4huqZ6iuY23G6ZFkUgSMl5pPqC7POb
	ZrBJqnb3R8n8fgLa2y3sj6eGW/xFBdhYVdI610AHjXz7N7qDRl5D7szvG6YcQT8zNdIYyc9Ya7t
	6RDqeZMjLk3iOjJFzQ8hUE98RGHj78hCJm8UQi0IoaKL5cqDtax18SnyyOfQ/WpbZdZPDvvWAfO
	t67pBuspJtP+2T26YWSyKPR4CCYQivnV6KMiw/4lOukBdRQfOevMdoVqlEzBRG3YSuSycA/hFkm
	ZHaU6EZGueor6/fUXI+b+cBgbIgggpSJQIK9kMIbjRqRmcqfVuVbIDjNxV839MwtfuuqhX4f5cD
	GfTqKycapsDwIftobnX5BjPJBAqr6s8
X-Received: by 2002:a05:6122:3d10:b0:5ec:16d2:4537 with SMTP id
 71dfb90a1353d-5ee8aebfff6mr31219358e0c.7.1796311185249; Thu, 03 Dec 2026
 07:19:45 -0800 (PST)
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <aw6rCnYaXneeFjaX@sgarzare-redhat> <20261201151024.544854-1-changyuanl@google.com>
 <aw_h2AFpqwAiuQZ8@sgarzare-redhat> <ca697fca-d278-473f-af49-73cb566773fa@oss.qualcomm.com>
 <axBqOXRPBvSgbwge@sgarzare-redhat>
In-Reply-To: <axBqOXRPBvSgbwge@sgarzare-redhat>
From: Changyuan Lyu <changyuanl@google.com>
Date: Thu, 3 Dec 2026 10:19:08 -0500
X-Gm-Features: Aa3M54rFn4GGur7RcoVTwNrBdZCS5Ol1U0hCyiYV9FhD48LHaCr_5bZc5Uhz5AY
Message-ID: <CAGzOjso7_k87Jkokxu9n9rZB5b=5FeW8H+=1E+8TpZGfSTDdaA@mail.gmail.com>
Subject: Re: [PATCH v2] libvhost-user: honor the offset of VHOST_USER_GET_CONFIG
To: Stefano Garzarella <sgarzare@redhat.com>, 
	=?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: mst@redhat.com, qemu-devel@nongnu.org, vhost-user@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:59=E2=80=AFPM Stefano Garzarella <sgarzare@redhat.=
com> wrote:
>
> On Wed, Dec 02, 2026 at 07:33:41PM +0100, Philippe Mathieu-Daud=C3=A9 wro=
te:
> >On 2/12/26 10:16, Stefano Garzarella wrote:
> >>On Tue, Dec 01, 2026 at 07:10:24AM -0800, Changyuan Lyu wrote:
> >>>In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
> >>>carries an offset into the config space of the virtio device, an acces=
s
> >>>size in bytes, and a byte array of that size with the contents of the
> >>>config space (see "Virtio device config space" in
> >>>docs/interop/vhost-user.rst). So a front-end may read any part of the
> >>>config space.
> >>>
> >>>vu_get_config() hands the payload buffer and the size of the request t=
o
> >>>the get_config() callback of the device, and ignores the offset. The
> >>>callback takes no offset and fills in the config space from its start,
> >>>so the reply always carries the first bytes of the config space,
> >>>whatever offset the front-end asked for.
> >>>
> >>>QEMU does not notice, because it always reads the whole config space
> >>>from offset 0. A front-end that forwards each config space access of
> >>>the guest driver gets wrong data for every access at a non-zero offset=
.
> >>>For example, with a vhost-user-blk export of qemu-storage-daemon, a
> >>>Linux guest gets the low bytes of the capacity in place of num_queues
> >>>and fails to probe the device:
> >>>
> >>> virtio_blk virtio0: MQ advertised but zero queues reported
> >>> virtio_blk virtio0: probe with driver virtio_blk failed with error -2=
2
> >>>
> >>>Ask the callback for the config space up to the end of the requested
> >>>range, and move the range to the start of the reply. This keeps the
> >>>callback as it is, so no device has to change. Reply with an error, a
> >>>zero-length payload as the specification says, if the range does not
> >>>fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
> >>>length beyond the end of their config space.
> >>>
> >>>Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config
> >>>space messages")
> >>>Signed-off-by: Changyuan Lyu <changyuanl@google.com>
> >>>---
> >>>Changes in v2:
> >>>- Separate the get_config callback check from the offset/size
> >>>bounds check
> >>> and unify the error path with goto err (Stefano).
> >>>---
> >>>subprojects/libvhost-user/libvhost-user.c | 33 ++++++++++++++++++-----
> >>>subprojects/libvhost-user/libvhost-user.h |  2 +-
> >>>2 files changed, 28 insertions(+), 7 deletions(-)
> >>
> >>Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
> >
> >Is this a fix we want in the next 11.2 release?
> >
>
> IIUC it's broken since we started to support those messages (2018), so
> more than 8 years LOL. I guess it's not super urgent.

Hi Philippe and Stefano,

Thanks for the review and feedback.

The patch is not urgent. Please feel free to queue it for whichever
release you consider appropriate.

Best,
Changyuan

>
> Thanks,
> Stefano
